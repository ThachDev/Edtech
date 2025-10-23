import 'package:equatable/equatable.dart';

/// Abstract class cho tất cả Auth Events
abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => [];
}

/// Event kiểm tra trạng thái đăng nhập khi khởi động app
class CheckAuthStatusEvent extends AuthEvent {}

/// Event đăng nhập
class LoginEvent extends AuthEvent {
  final String email;
  final String password;

  const LoginEvent({
    required this.email,
    required this.password,
  });

  @override
  List<Object?> get props => [email, password];
}

/// Event đăng ký
class RegisterEvent extends AuthEvent {
  final String email;
  final String password;
  final String name;
  final String role;

  const RegisterEvent({
    required this.email,
    required this.password,
    required this.name,
    required this.role,
  });

  @override
  List<Object?> get props => [email, password, name, role];
}

/// Event đăng xuất
class LogoutEvent extends AuthEvent {}