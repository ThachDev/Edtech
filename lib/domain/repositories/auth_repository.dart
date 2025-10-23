import '../entities/user_entity.dart';

/// Abstract Repository cho Authentication
/// Domain layer chỉ định nghĩa contract, không implement
abstract class AuthRepository {
  /// Đăng nhập với email và password
  /// Throws Exception nếu có lỗi
  Future<UserEntity> login({
    required String email,
    required String password,
  });

  /// Đăng ký tài khoản mới
  /// Throws Exception nếu có lỗi
  Future<UserEntity> register({
    required String email,
    required String password,
    required String name,
    required String role,
  });

  /// Đăng xuất
  /// Throws Exception nếu có lỗi
  Future<void> logout();

  /// Lấy thông tin user hiện tại
  /// Return null nếu chưa đăng nhập
  Future<UserEntity?> getCurrentUser();
}