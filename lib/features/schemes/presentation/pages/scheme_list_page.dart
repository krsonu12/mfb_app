import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:mfb_app/features/schemes/presentation/bloc/scheme_list/scheme_list_event.dart';
import 'package:mfb_app/features/schemes/presentation/bloc/scheme_list/scheme_list_state.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/theme/bloc/theme_bloc.dart';
import '../../../../core/theme/bloc/theme_event.dart';
import '../../../../core/theme/bloc/theme_state.dart';
import '../../../../core/widgets/app_error_widget.dart';
import '../../../../routes/app_routes.dart';
import '../../../../features/auth/presentation/bloc/auth_bloc.dart';
import '../../../../features/auth/presentation/bloc/auth_event.dart';
import '../../../../features/auth/presentation/bloc/auth_state.dart';
import '../bloc/scheme_list/scheme_list_bloc.dart';
import '../widgets/scheme_list_item.dart';
import '../widgets/scheme_list_shimmer.dart';

class SchemeListPage extends StatelessWidget {
  const SchemeListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) =>
              sl<SchemeListBloc>()..add(const SchemeListFetchRequested()),
        ),
        BlocProvider(create: (_) => sl<AuthBloc>()),
        BlocProvider(
          create: (_) => sl<ThemeBloc>()..add(const LoadThemeEvent()),
        ),
      ],
      child: const _SchemeListView(),
    );
  }
}

class _SchemeListView extends StatefulWidget {
  const _SchemeListView();

  @override
  State<_SchemeListView> createState() => _SchemeListViewState();
}

class _SchemeListViewState extends State<_SchemeListView> {
  final _searchController = TextEditingController();
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    // Trigger load-more when within 200px of the bottom.
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      context.read<SchemeListBloc>().add(const SchemeListLoadMoreRequested());
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthUnauthenticated) {
          context.go(AppRoutes.login);
        }
      },
      child: Scaffold(
        appBar: _buildAppBar(context),
        body: Column(
          children: [
            _buildSearchBar(context),
            Expanded(child: _buildBody()),
          ],
        ),
      ),
    );
  }

  AppBar _buildAppBar(BuildContext context) {
    return AppBar(
      title: const Text('Mutual Funds'),
      actions: [
        BlocBuilder<ThemeBloc, ThemeState>(
          builder: (context, state) => IconButton(
            icon: Icon(
              state.themeMode == ThemeMode.dark
                  ? Icons.light_mode_rounded
                  : Icons.dark_mode_rounded,
            ),
            onPressed: () =>
                context.read<ThemeBloc>().add(const ToggleThemeEvent()),
            tooltip: 'Toggle theme',
          ),
        ),
        IconButton(
          icon: const Icon(Icons.logout_rounded),
          onPressed: () =>
              context.read<AuthBloc>().add(const AuthLogoutRequested()),
          tooltip: 'Sign out',
        ),
      ],
    );
  }

  Widget _buildSearchBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: TextField(
        controller: _searchController,
        onChanged: (query) =>
            context.read<SchemeListBloc>().add(SchemeListSearchChanged(query)),
        decoration: InputDecoration(
          hintText: 'Search schemes...',
          prefixIcon: const Icon(Icons.search_rounded),
          suffixIcon: ValueListenableBuilder(
            valueListenable: _searchController,
            builder: (_, value, __) => value.text.isNotEmpty
                ? IconButton(
                    icon: const Icon(Icons.clear_rounded),
                    onPressed: () {
                      _searchController.clear();
                      context.read<SchemeListBloc>().add(
                        const SchemeListSearchChanged(''),
                      );
                    },
                  )
                : const SizedBox.shrink(),
          ),
        ),
      ),
    );
  }

  Widget _buildBody() {
    return BlocBuilder<SchemeListBloc, SchemeListState>(
      builder: (context, state) {
        if (state is SchemeListLoading || state is SchemeListInitial) {
          return const SchemeListShimmer();
        }
        if (state is SchemeListError) {
          return AppErrorWidget(
            message: state.message,
            onRetry: () => context.read<SchemeListBloc>().add(
              const SchemeListFetchRequested(),
            ),
          );
        }
        if (state is SchemeListLoaded) {
          return _buildList(context, state);
        }
        return const SizedBox.shrink();
      },
    );
  }

  Widget _buildList(BuildContext context, SchemeListLoaded state) {
    final schemes = state.filteredSchemes;
    final showLoadingFooter = state.isLoadingMore;
    final showEndOfResults = !state.hasMore && schemes.isNotEmpty;

    // Auto-fetching in the background after a search typed — show full spinner.
    if (schemes.isEmpty && state.isLoadingMore) {
      return const Center(child: CircularProgressIndicator());
    }

    // Truly empty — no matches even after exhausting all pages.
    if (schemes.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.search_off_rounded,
              size: 56,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
            const SizedBox(height: 12),
            Text(
              'No schemes found',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ],
        ),
      );
    }

    // +1 for the footer (loading spinner or "end of results" label).
    final itemCount =
        schemes.length + (showLoadingFooter || showEndOfResults ? 1 : 0);

    return ListView.separated(
      controller: _scrollController,
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
      itemCount: itemCount,
      separatorBuilder: (_, __) => const SizedBox(height: 8),
      itemBuilder: (context, index) {
        // Footer row.
        if (index == schemes.length) {
          if (showLoadingFooter) {
            return const Padding(
              padding: EdgeInsets.symmetric(vertical: 16),
              child: Center(child: CircularProgressIndicator()),
            );
          }
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Center(
              child: Text(
                'All schemes loaded',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          );
        }

        final scheme = schemes[index];
        return SchemeListItem(
          scheme: scheme,
          onTap: () => context.push(
            AppRoutes.schemeDetailPath(scheme.schemeCode.toString()),
            extra: scheme.schemeName,
          ),
        );
      },
    );
  }
}
