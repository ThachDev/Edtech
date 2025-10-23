import '../../repositories/auth_repository.dart';

/// Use Case cho việc đăng xuất
class LogoutUseCase {
  final AuthRepository repository;

  LogoutUseCase(this.repository);

  Future<void> call() async {
    return await repository.logout();
  }
}