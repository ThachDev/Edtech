import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/usecases/course/getCourseDetail_usecase.dart';
import '../../../domain/usecases/course/getCourse_usecase.dart';
import 'course_event.dart';
import 'course_state.dart';

/// CourseBloc - Quản lý state cho Course
class CourseBloc extends Bloc<CourseEvent, CourseState> {
  final GetCoursesUseCase getCoursesUseCase;
  final GetCourseDetailUseCase getCourseDetailUseCase;

  CourseBloc({
    required this.getCoursesUseCase,
    required this.getCourseDetailUseCase,
  }) : super(CourseInitial()) {
    on<LoadCoursesEvent>(_onLoadCourses);
    on<LoadCourseDetailEvent>(_onLoadCourseDetail);
  }

  /// Xử lý event load danh sách khóa học
  Future<void> _onLoadCourses(
      LoadCoursesEvent event,
      Emitter<CourseState> emit,
      ) async {
    emit(CourseLoading());

    try {
      final courses = await getCoursesUseCase();
      emit(CoursesLoaded(courses));
    } catch (e) {
      emit(CourseError(e.toString()));
    }
  }

  /// Xử lý event load chi tiết khóa học
  Future<void> _onLoadCourseDetail(
      LoadCourseDetailEvent event,
      Emitter<CourseState> emit,
      ) async {
    emit(CourseLoading());

    try {
      final course = await getCourseDetailUseCase(event.courseId);
      emit(CourseDetailLoaded(course));
    } catch (e) {
      emit(CourseError(e.toString()));
    }
  }
}