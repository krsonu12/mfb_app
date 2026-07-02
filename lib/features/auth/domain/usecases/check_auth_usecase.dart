import '../../../../core/errors/failures.dart';
import '../entities/auth_entity.dart';
import '../repositories/auth_repository.dart';

class CheckAuthUseCase {
  final AuthRepository _repository;

  const CheckAuthUseCase(this._repository);

  Future<(AuthEntity?, Failure?)> call() async {
    return _repository.checkAuth();
  }
}
