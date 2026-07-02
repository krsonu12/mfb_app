import 'package:dio/dio.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/network/error_mapper.dart';
import '../dto/scheme_dto.dart';
import '../dto/scheme_detail_dto.dart';

abstract class SchemeRemoteDatasource {
  /// Fetches a page of schemes using server-side pagination.
  /// [offset] is the number of items to skip; [limit] is the page size.
  Future<List<SchemeDto>> getSchemes({
    int offset = 0,
    int limit = AppConstants.schemesPageSize,
  });

  Future<SchemeDetailDto> getSchemeDetail(int schemeCode);
}

class SchemeRemoteDatasourceImpl implements SchemeRemoteDatasource {
  final Dio _dio;

  const SchemeRemoteDatasourceImpl(this._dio);

  @override
  Future<List<SchemeDto>> getSchemes({
    int offset = 0,
    int limit = AppConstants.schemesPageSize,
  }) async {
    try {
      final response = await _dio.get(
        AppConstants.mfListEndpoint,
        queryParameters: {'limit': limit, 'offset': offset},
      );
      final list = response.data as List<dynamic>;
      return list
          .map((e) => SchemeDto.fromJson(e as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      final failure = ErrorMapper.fromDioException(e);
      throw ParseException(failure.message);
    } catch (e) {
      if (e is ParseException) rethrow;
      throw const ParseException('Failed to load schemes.');
    }
  }

  @override
  Future<SchemeDetailDto> getSchemeDetail(int schemeCode) async {
    try {
      final response = await _dio.get(
        '${AppConstants.mfDetailEndpoint}$schemeCode',
      );
      return SchemeDetailDto.fromJson(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      final failure = ErrorMapper.fromDioException(e);
      throw ParseException(failure.message);
    } catch (e) {
      throw const ParseException('Failed to load scheme details.');
    }
  }
}
