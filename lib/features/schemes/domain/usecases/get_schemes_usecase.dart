import '../../../../core/errors/failures.dart';
import '../entities/scheme_entity.dart';
import '../repositories/scheme_repository.dart';

class GetSchemesUseCase {
  final SchemeRepository _repository;

  const GetSchemesUseCase(this._repository);

  Future<(List<SchemeEntity>?, Failure?)> call({
    int offset = 0,
    int limit = 20,
  }) async {
    return _repository.getSchemes(offset: offset, limit: limit);
  }
}
