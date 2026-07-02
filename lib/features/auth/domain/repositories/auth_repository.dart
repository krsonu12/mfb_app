import '../../../../core/errors/failures.dart';
import '../entities/auth_entity.dart';

abstract class AuthRepository {
  /// Validates credentials locally and stores a dummy token.
  Future<(AuthEntity?, Failure?)> login({
    required String email,
    required String password,
  });

  /// Reads the stored token and returns an AuthEntity.
  Future<(AuthEntity?, Failure?)> checkAuth();

  /// Removes the stored token.
  Future<(bool, Failure?)> logout();
}
