import '../../entities/user_entity.dart';
import '../../repositories/auth_repository.dart';

/// Use Case để lấy thông tin user hiện tại
class GetCurrentUserUseCase {
  final AuthRepository repository;

  GetCurrentUserUseCase(this.repository);

  Future<UserEntity?> call() async {
    return await repository.getCurrentUser();
  }
}