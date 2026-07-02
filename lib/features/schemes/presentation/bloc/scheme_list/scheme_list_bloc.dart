import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mfb_app/core/constants/app_constants.dart';
import 'package:mfb_app/features/schemes/domain/usecases/get_schemes_usecase.dart';
import 'scheme_list_event.dart';
import 'scheme_list_state.dart';

class SchemeListBloc extends Bloc<SchemeListEvent, SchemeListState> {
  final GetSchemesUseCase _getSchemesUseCase;

  SchemeListBloc(this._getSchemesUseCase) : super(const SchemeListInitial()) {
    on<SchemeListFetchRequested>(_onFetch);
    on<SchemeListLoadMoreRequested>(_onLoadMore);
    on<SchemeListSearchChanged>(_onSearchChanged);
  }

  // ── Initial fetch (offset 0) ──────────────────────────────────────────────

  Future<void> _onFetch(
    SchemeListFetchRequested event,
    Emitter<SchemeListState> emit,
  ) async {
    emit(const SchemeListLoading());

    final (schemes, failure) = await _getSchemesUseCase(
      offset: 0,
      limit: AppConstants.schemesPageSize,
    );

    if (failure != null) {
      emit(SchemeListError(message: failure.message));
      return;
    }

    final loaded = schemes ?? [];
    emit(
      SchemeListLoaded(
        allSchemes: loaded,
        filteredSchemes: loaded,
        nextOffset: loaded.length,
        // If the first page is already smaller than the limit, nothing more to load.
        hasMore: loaded.length >= AppConstants.schemesPageSize,
      ),
    );
  }

  // ── Load next page ────────────────────────────────────────────────────────

  Future<void> _onLoadMore(
    SchemeListLoadMoreRequested event,
    Emitter<SchemeListState> emit,
  ) async {
    final current = state;
    if (current is! SchemeListLoaded) return;
    if (!current.hasMore || current.isLoadingMore) return;

    // While searching, we don't paginate — the user sees filtered results.
    if (current.searchQuery.isNotEmpty) return;

    emit(current.copyWith(isLoadingMore: true));

    final (newSchemes, failure) = await _getSchemesUseCase(
      offset: current.nextOffset,
      limit: AppConstants.schemesPageSize,
    );

    if (failure != null) {
      emit(current.copyWith(isLoadingMore: false));
      return;
    }

    final incoming = newSchemes ?? [];
    final merged = [...current.allSchemes, ...incoming];

    emit(
      current.copyWith(
        allSchemes: merged,
        filteredSchemes: merged,
        nextOffset: current.nextOffset + incoming.length,
        hasMore: incoming.length >= AppConstants.schemesPageSize,
        isLoadingMore: false,
      ),
    );
  }

  // ── Search / filter ───────────────────────────────────────────────────────

  void _onSearchChanged(
    SchemeListSearchChanged event,
    Emitter<SchemeListState> emit,
  ) {
    final current = state;
    if (current is! SchemeListLoaded) return;

    final query = event.query.toLowerCase().trim();
    final filtered = query.isEmpty
        ? current.allSchemes
        : current.allSchemes
              .where(
                (s) =>
                    s.schemeName.toLowerCase().contains(query) ||
                    s.schemeCode.toString().contains(query),
              )
              .toList();

    emit(current.copyWith(filteredSchemes: filtered, searchQuery: event.query));
  }
}
