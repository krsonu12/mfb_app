import 'package:dio/dio.dart';
import '../../../../core/errors/exceptions.dart';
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
      return (SchemeMapper.toEntityList(dtos), null);
    } on DioException catch (e) {
      return (null, ErrorMapper.fromDioException(e));
    } on ParseException catch (e) {
      return (null, UnknownFailure(e.message));
    } catch (_) {
      return (null, const UnknownFailure());
    }
  }

  @override
  Future<(SchemeDetailEntity?, Failure?)> getSchemeDetail(
    int schemeCode,
  ) async {
    try {
      final dto = await _datasource.getSchemeDetail(schemeCode);
      return (SchemeMapper.detailToEntity(dto, schemeCode), null);
    } on DioException catch (e) {
      return (null, ErrorMapper.fromDioException(e));
    } on ParseException catch (e) {
      return (null, UnknownFailure(e.message));
    } catch (_) {
      return (null, const UnknownFailure());
    }
  }
}
