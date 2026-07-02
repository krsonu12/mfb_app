import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mfb_app/core/constants/app_constants.dart';
import 'package:mfb_app/features/schemes/domain/entities/scheme_entity.dart';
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

  // ── Helpers ───────────────────────────────────────────────────────────────

  List<SchemeEntity> _applyFilter(List<SchemeEntity> schemes, String query) {
    final q = query.toLowerCase().trim();
    if (q.isEmpty) return schemes;
    return schemes
        .where(
          (s) =>
              s.schemeName.toLowerCase().contains(q) ||
              s.schemeCode.toString().contains(q),
        )
        .toList();
  }

  /// Fetches pages from [offset] until [filteredSchemes] reaches
  /// [minFilteredCount] or there are no more pages.
  /// Emits intermediate loading states so the UI spinner stays visible.
  Future<SchemeListLoaded> _fetchUntilEnough({
    required Emitter<SchemeListState> emit,
    required SchemeListLoaded current,
    required int minFilteredCount,
  }) async {
    var state = current;

    while (state.hasMore &&
        state.filteredSchemes.length < minFilteredCount &&
        !isClosed) {
      emit(state.copyWith(isLoadingMore: true));

      final (newSchemes, failure) = await _getSchemesUseCase(
        offset: state.nextOffset,
        limit: AppConstants.schemesPageSize,
      );

      if (failure != null || newSchemes == null) {
        state = state.copyWith(isLoadingMore: false);
        break;
      }

      final mergedAll = [...state.allSchemes, ...newSchemes];
      final mergedFiltered = _applyFilter(mergedAll, state.searchQuery);

      state = state.copyWith(
        allSchemes: mergedAll,
        filteredSchemes: mergedFiltered,
        nextOffset: state.nextOffset + newSchemes.length,
        hasMore: newSchemes.length >= AppConstants.schemesPageSize,
        isLoadingMore: false,
      );
    }

    return state;
  }

  // ── Initial fetch ─────────────────────────────────────────────────────────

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
        hasMore: loaded.length >= AppConstants.schemesPageSize,
      ),
    );
  }

  // ── Load more (scroll trigger) ────────────────────────────────────────────

  Future<void> _onLoadMore(
    SchemeListLoadMoreRequested event,
    Emitter<SchemeListState> emit,
  ) async {
    final current = state;
    if (current is! SchemeListLoaded) return;
    if (!current.hasMore || current.isLoadingMore) return;

    final next = await _fetchUntilEnough(
      emit: emit,
      current: current,
      // Load at least one full page worth of filtered results.
      minFilteredCount:
          current.filteredSchemes.length + AppConstants.schemesPageSize,
    );

    emit(next);
  }

  // ── Search ────────────────────────────────────────────────────────────────

  Future<void> _onSearchChanged(
    SchemeListSearchChanged event,
    Emitter<SchemeListState> emit,
  ) async {
    final current = state;
    if (current is! SchemeListLoaded) return;

    // Apply filter immediately on what we already have.
    final immediateFiltered = _applyFilter(current.allSchemes, event.query);
    var updated = current.copyWith(
      filteredSchemes: immediateFiltered,
      searchQuery: event.query,
    );
    emit(updated);

    // If the result is too sparse, keep fetching more pages automatically
    // so the list fills up without requiring the user to scroll.
    if (event.query.trim().isNotEmpty &&
        updated.filteredSchemes.length < AppConstants.schemesPageSize &&
        updated.hasMore) {
      updated = await _fetchUntilEnough(
        emit: emit,
        current: updated,
        minFilteredCount: AppConstants.schemesPageSize,
      );
      emit(updated);
    }
  }
}
