import '../../../../core/errors/failures.dart';
import '../entities/scheme_detail_entity.dart';
import '../repositories/scheme_repository.dart';

class GetSchemeDetailUseCase {
  final SchemeRepository _repository;

  const GetSchemeDetailUseCase(this._repository);

  Future<(SchemeDetailEntity?, Failure?)> call(int schemeCode) async {
    return _repository.getSchemeDetail(schemeCode);
  }
}
