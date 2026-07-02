import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mfb_app/features/schemes/domain/usecases/get_scheme_detail_usecase.dart';
import 'scheme_detail_event.dart';
import 'scheme_detail_state.dart';

class SchemeDetailBloc extends Bloc<SchemeDetailEvent, SchemeDetailState> {
  final GetSchemeDetailUseCase _getSchemeDetailUseCase;

  SchemeDetailBloc(this._getSchemeDetailUseCase)
    : super(const SchemeDetailInitial()) {
    on<SchemeDetailFetchRequested>(_onFetch);
  }

  Future<void> _onFetch(
    SchemeDetailFetchRequested event,
    Emitter<SchemeDetailState> emit,
  ) async {
    emit(const SchemeDetailLoading());
    final (detail, failure) = await _getSchemeDetailUseCase(event.schemeCode);
    if (failure != null) {
      emit(SchemeDetailError(message: failure.message));
    } else if (detail != null) {
      emit(SchemeDetailLoaded(detail: detail));
    } else {
      emit(const SchemeDetailError(message: 'No data found for this scheme.'));
    }
  }
}
