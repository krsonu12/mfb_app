import 'package:dio/dio.dart';
import '../errors/failures.dart';

class ErrorMapper {
  ErrorMapper._();

  static Failure fromDioException(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.sendTimeout:
        return const TimeoutFailure();
      case DioExceptionType.connectionError:
        return const NetworkFailure();
      case DioExceptionType.badResponse:
        final statusCode = e.response?.statusCode;
        if (statusCode == 401 || statusCode == 403) {
          return const UnauthorizedFailure();
        }
        return ServerFailure('Server error ($statusCode). Please try again.');
      default:
        return const UnknownFailure();
    }
  }

  static Failure fromException(Object e) {
    if (e is DioException) return fromDioException(e);
    return const UnknownFailure();
  }
}
