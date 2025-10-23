import '../../entities/course_entity.dart';
import '../../repositories/course_repository.dart';

/// Use Case để lấy chi tiết một khóa học
class GetCourseDetailUseCase {
  final CourseRepository repository;

  GetCourseDetailUseCase(this.repository);

  Future<CourseEntity> call(String courseId) async {
    return await repository.getCourseDetail(courseId);
  }
}