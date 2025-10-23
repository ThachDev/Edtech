import '../../entities/user_entity.dart';
import '../../repositories/auth_repository.dart';

/// Use Case cho việc đăng ký tài khoản
class RegisterUseCase {
  final AuthRepository repository;

  RegisterUseCase(this.repository);

  Future<UserEntity> call({
    required String email,
    required String password,
    required String name,
    required String role,
  }) async {
    return await repository.register(
      email: email,
      password: password,
      name: name,
      role: role,
    );
  }
}