import 'package:equatable/equatable.dart';
import '../../../domain/entities/user_entity.dart';

/// Abstract class cho tất cả Auth States
abstract class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object?> get props => [];
}

/// State ban đầu
class AuthInitial extends AuthState {}

/// State đang xử lý (loading)
class AuthLoading extends AuthState {}

/// State đăng nhập thành công
class AuthAuthenticated extends AuthState {
  final UserEntity user;

  const AuthAuthenticated(this.user);

  @override
  List<Object?> get props => [user];
}

/// State chưa đăng nhập
class AuthUnauthenticated extends AuthState {}

/// State xảy ra lỗi
class AuthError extends AuthState {
  final String message;

  const AuthError(this.message);

  @override
  List<Object?> get props => [message];
}