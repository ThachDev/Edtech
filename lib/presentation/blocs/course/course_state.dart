import 'package:equatable/equatable.dart';
import '../../../domain/entities/course_entity.dart';

/// Abstract class cho tất cả Course States
abstract class CourseState extends Equatable {
  const CourseState();

  @override
  List<Object?> get props => [];
}

/// State ban đầu
class CourseInitial extends CourseState {}

/// State đang load
class CourseLoading extends CourseState {}

/// State load danh sách thành công
class CoursesLoaded extends CourseState {
  final List<CourseEntity> courses;

  const CoursesLoaded(this.courses);

  @override
  List<Object?> get props => [courses];
}

/// State load chi tiết thành công
class CourseDetailLoaded extends CourseState {
  final CourseEntity course;

  const CourseDetailLoaded(this.course);

  @override
  List<Object?> get props => [course];
}

/// State xảy ra lỗi
class CourseError extends CourseState {
  final String message;

  const CourseError(this.message);

  @override
  List<Object?> get props => [message];
}