import '../../../../core/errors/failures.dart';
import '../entities/scheme_entity.dart';
import '../entities/scheme_detail_entity.dart';

abstract class SchemeRepository {
  Future<(List<SchemeEntity>?, Failure?)> getSchemes({
    int offset = 0,
    int limit = 20,
  });
  Future<(SchemeDetailEntity?, Failure?)> getSchemeDetail(int schemeCode);
}
