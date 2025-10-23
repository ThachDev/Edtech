import '../../entities/user_entity.dart';
import '../../repositories/auth_repository.dart';

/// Use Case cho việc đăng nhập
/// Mỗi use case đại diện cho 1 business logic cụ thể
class LoginUseCase {
  final AuthRepository repository;

  LoginUseCase(this.repository);

  Future<UserEntity> call({
    required String email,
    required String password,
  }) async {
    return await repository.login(email: email, password: password);
  }
}