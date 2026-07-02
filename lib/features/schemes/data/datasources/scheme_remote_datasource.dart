import 'package:dio/dio.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/network/error_mapper.dart';
import '../dto/scheme_dto.dart';
import '../dto/scheme_detail_dto.dart';

abstract class SchemeRemoteDatasource {
  Future<List<SchemeDto>> getSchemes();
  Future<SchemeDetailDto> getSchemeDetail(int schemeCode);
}

class SchemeRemoteDatasourceImpl implements SchemeRemoteDatasource {
  final Dio _dio;

  const SchemeRemoteDatasourceImpl(this._dio);

  @override
  Future<List<SchemeDto>> getSchemes() async {
    try {
      final response = await _dio.get(AppConstants.mfListEndpoint);
      final list = response.data as List<dynamic>;
      return list
          .map((e) => SchemeDto.fromJson(e as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      final failure = ErrorMapper.fromDioException(e);
      throw ParseException(failure.message);
    } catch (e) {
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
