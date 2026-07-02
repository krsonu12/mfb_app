import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mfb_app/features/schemes/domain/usecases/get_schemes_usecase.dart';
import 'scheme_list_event.dart';
import 'scheme_list_state.dart';

class SchemeListBloc extends Bloc<SchemeListEvent, SchemeListState> {
  final GetSchemesUseCase _getSchemesUseCase;

  SchemeListBloc(this._getSchemesUseCase) : super(const SchemeListInitial()) {
    on<SchemeListFetchRequested>(_onFetch);
    on<SchemeListSearchChanged>(_onSearchChanged);
  }

  Future<void> _onFetch(
    SchemeListFetchRequested event,
    Emitter<SchemeListState> emit,
  ) async {
    emit(const SchemeListLoading());
    final (schemes, failure) = await _getSchemesUseCase();
    if (failure != null) {
      emit(SchemeListError(message: failure.message));
    } else {
      emit(
        SchemeListLoaded(
          allSchemes: schemes ?? [],
          filteredSchemes: schemes ?? [],
        ),
      );
    }
  }

  void _onSearchChanged(
    SchemeListSearchChanged event,
    Emitter<SchemeListState> emit,
  ) {
    final current = state;
    if (current is SchemeListLoaded) {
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
      emit(
        SchemeListLoaded(
          allSchemes: current.allSchemes,
          filteredSchemes: filtered,
          searchQuery: event.query,
        ),
      );
    }
  }
}
