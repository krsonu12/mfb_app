import '../../../../core/constants/app_constants.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/auth_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_local_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthLocalDatasource _datasource;

  const AuthRepositoryImpl(this._datasource);

  @override
  Future<(AuthEntity?, Failure?)> login({
    required String email,
    required String password,
  }) async {
    try {
      // No real auth — store a dummy token on valid credentials
      const token = AppConstants.dummyAuthToken;
      await _datasource.saveToken(token);
      return (AuthEntity(token: token), null);
    } catch (_) {
      return (null, const UnknownFailure());
    }
  }

  @override
  Future<(AuthEntity?, Failure?)> checkAuth() async {
    try {
      final token = await _datasource.getToken();
      if (token != null && token.isNotEmpty) {
        return (AuthEntity(token: token), null);
      }
      return (null, null);
    } catch (_) {
      return (null, const UnknownFailure());
    }
  }

  @override
  Future<(bool, Failure?)> logout() async {
    try {
      await _datasource.clearToken();
      return (true, null);
    } catch (_) {
      return (false, const UnknownFailure());
    }
  }
}
