import '../../../../core/constants/app_constants.dart';
import '../../../../core/storage/secure_storage_service.dart';

abstract class AuthLocalDatasource {
  Future<void> saveToken(String token);
  Future<String?> getToken();
  Future<void> clearToken();
}

class AuthLocalDatasourceImpl implements AuthLocalDatasource {
  final SecureStorageService _secureStorage;

  const AuthLocalDatasourceImpl(this._secureStorage);

  @override
  Future<void> saveToken(String token) async {
    await _secureStorage.write(AppConstants.authTokenKey, token);
  }

  @override
  Future<String?> getToken() async {
    return _secureStorage.read(AppConstants.authTokenKey);
  }

  @override
  Future<void> clearToken() async {
    await _secureStorage.delete(AppConstants.authTokenKey);
  }
}
