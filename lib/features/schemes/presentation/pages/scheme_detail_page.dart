import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mfb_app/features/schemes/presentation/bloc/scheme_detail/scheme_detail_event.dart';
import 'package:mfb_app/features/schemes/presentation/bloc/scheme_detail/scheme_detail_state.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_error_widget.dart';
import '../../domain/entities/nav_entry_entity.dart';
import '../bloc/scheme_detail/scheme_detail_bloc.dart';
import '../widgets/invest_bottom_sheet.dart';
import '../widgets/scheme_detail_shimmer.dart';

class SchemeDetailPage extends StatelessWidget {
  final String schemeCode;
  final String schemeName;

  const SchemeDetailPage({
    super.key,
    required this.schemeCode,
    required this.schemeName,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          sl<SchemeDetailBloc>()
            ..add(SchemeDetailFetchRequested(int.parse(schemeCode))),
      child: _SchemeDetailView(schemeName: schemeName, schemeCode: schemeCode),
    );
  }
}

class _SchemeDetailView extends StatelessWidget {
  final String schemeName;
  final String schemeCode;

  const _SchemeDetailView({required this.schemeName, required this.schemeCode});

  void _openInvestSheet(BuildContext context, String name) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => InvestBottomSheet(schemeName: name),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Scheme Detail')),
      body: BlocBuilder<SchemeDetailBloc, SchemeDetailState>(
        builder: (context, state) {
          if (state is SchemeDetailLoading || state is SchemeDetailInitial) {
            return const SchemeDetailShimmer();
          }
          if (state is SchemeDetailError) {
            return AppErrorWidget(
              message: state.message,
              onRetry: () => context.read<SchemeDetailBloc>().add(
                SchemeDetailFetchRequested(int.parse(schemeCode)),
              ),
            );
          }
          if (state is SchemeDetailLoaded) {
            return _buildContent(context, state);
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildContent(BuildContext context, SchemeDetailLoaded state) {
    final detail = state.detail;
    final resolvedName = detail.schemeName.isNotEmpty
        ? detail.schemeName
        : schemeName;

    return Stack(
      children: [
        CustomScrollView(
          slivers: [
            _buildSchemeHeader(context, resolvedName),
            _buildNavHistoryHeader(context, detail.navHistory.length),
            _buildNavList(context, detail.navHistory),
            // Bottom padding for the button
            const SliverToBoxAdapter(child: SizedBox(height: 100)),
          ],
        ),
        _buildInvestButton(context, resolvedName),
      ],
    );
  }

  Widget _buildSchemeHeader(BuildContext context, String name) {
    return SliverToBoxAdapter(
      child: Container(
        margin: const EdgeInsets.all(16),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.primary.withOpacity(0.08),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.primary.withOpacity(0.2)),
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(12),
              ),
              alignment: Alignment.center,
              child: Text(
                name.isNotEmpty ? name[0].toUpperCase() : 'M',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Code: $schemeCode',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavHistoryHeader(BuildContext context, int count) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
        child: Row(
          children: [
            Text(
              'NAV History',
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                '$count entries',
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavList(BuildContext context, List<NavEntryEntity> navHistory) {
    if (navHistory.isEmpty) {
      return const SliverToBoxAdapter(
        child: Padding(
          padding: EdgeInsets.all(32),
          child: Center(child: Text('No NAV history available.')),
        ),
      );
    }

    return SliverList(
      delegate: SliverChildBuilderDelegate((context, index) {
        final entry = navHistory[index];
        final isEven = index % 2 == 0;
        return _NavEntryTile(entry: entry, isEven: isEven);
      }, childCount: navHistory.length),
    );
  }

  Widget _buildInvestButton(BuildContext context, String name) {
    return Positioned(
      left: 0,
      right: 0,
      bottom: 0,
      child: Container(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
        decoration: BoxDecoration(
          color: Theme.of(context).scaffoldBackgroundColor,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 12,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: ElevatedButton.icon(
          onPressed: () => _openInvestSheet(context, name),
          icon: const Icon(Icons.add_rounded),
          label: const Text('Invest Now'),
        ),
      ),
    );
  }
}

class _NavEntryTile extends StatelessWidget {
  final NavEntryEntity entry;
  final bool isEven;

  const _NavEntryTile({required this.entry, required this.isEven});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isEven
        ? Colors.transparent
        : (isDark
              ? Colors.white.withOpacity(0.03)
              : Colors.black.withOpacity(0.02));

    return Container(
      color: bgColor,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(
                Icons.calendar_today_rounded,
                size: 14,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
              const SizedBox(width: 8),
              Text(entry.date, style: Theme.of(context).textTheme.bodyMedium),
            ],
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.accent.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              '₹ ${entry.nav}',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: AppColors.accent,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
