import '../../../../core/errors/failures.dart';
import '../../../../core/utils/validators.dart';
import '../entities/auth_entity.dart';
import '../repositories/auth_repository.dart';

class LoginUseCase {
  final AuthRepository _repository;

  const LoginUseCase(this._repository);

  Future<(AuthEntity?, Failure?)> call({
    required String email,
    required String password,
  }) async {
    final emailError = Validators.validateEmail(email);
    if (emailError != null) {
      return (null, ValidationFailure(emailError));
    }

    final passwordError = Validators.validatePassword(password);
    if (passwordError != null) {
      return (null, ValidationFailure(passwordError));
    }

    return _repository.login(email: email, password: password);
  }
}
