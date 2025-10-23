import 'package:equatable/equatable.dart';

/// Abstract class cho tất cả Course Events
abstract class CourseEvent extends Equatable {
  const CourseEvent();

  @override
  List<Object?> get props => [];
}

/// Event load danh sách khóa học
class LoadCoursesEvent extends CourseEvent {}

/// Event load chi tiết một khóa học
class LoadCourseDetailEvent extends CourseEvent {
  final String courseId;

  const LoadCourseDetailEvent(this.courseId);

  @override
  List<Object?> get props => [courseId];
}