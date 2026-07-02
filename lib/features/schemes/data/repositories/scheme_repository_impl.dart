import 'package:dio/dio.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/network/error_mapper.dart';
import '../../domain/entities/scheme_entity.dart';
import '../../domain/entities/scheme_detail_entity.dart';
import '../../domain/repositories/scheme_repository.dart';
import '../datasources/scheme_remote_datasource.dart';
import '../models/scheme_mapper.dart';

class SchemeRepositoryImpl implements SchemeRepository {
  final SchemeRemoteDatasource _datasource;

  const SchemeRepositoryImpl(this._datasource);

  @override
  Future<(List<SchemeEntity>?, Failure?)> getSchemes({
    int offset = 0,
    int limit = 20,
  }) async {
    try {
      final dtos = await _datasource.getSchemes(offset: offset, limit: limit);
      final entities = SchemeMapper.toEntityList(dtos);
      return (entities, null);
    } on DioException catch (e) {
      return (null, ErrorMapper.fromDioException(e));
    } catch (e) {
      return (null, UnknownFailure(e.toString()));
    }
  }

  @override
  Future<(SchemeDetailEntity?, Failure?)> getSchemeDetail(
    int schemeCode,
  ) async {
    try {
      final dto = await _datasource.getSchemeDetail(schemeCode);
      final entity = SchemeMapper.detailToEntity(dto, schemeCode);
      return (entity, null);
    } on DioException catch (e) {
      return (null, ErrorMapper.fromDioException(e));
    } catch (e) {
      return (null, UnknownFailure(e.toString()));
    }
  }
}
