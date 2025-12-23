import '../repositories/auth_repository.dart';
import '../entities/login_entity.dart';

class LoginUseCase {
  final AuthRepository repository;

  LoginUseCase(this.repository);

  Future<LoginEntity> call(String email, String password) {
    return repository.login(email, password);
  }
}
