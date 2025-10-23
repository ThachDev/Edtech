import 'package:equatable/equatable.dart';

abstract class CourseEvent extends Equatable {
  const CourseEvent();

  @override
  List<Object?> get props => [];
}

class LoadCoursesEvent extends CourseEvent {}

class LoadCourseDetailEvent extends CourseEvent {
  final String courseId;

  const LoadCourseDetailEvent(this.courseId);

  @override
  List<Object?> get props => [courseId];
}