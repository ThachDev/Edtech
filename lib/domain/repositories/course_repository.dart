import '../entities/course_entity.dart';

/// Abstract Repository cho Course
abstract class CourseRepository {
  /// Lấy danh sách tất cả khóa học
  /// Throws Exception nếu có lỗi
  Future<List<CourseEntity>> getCourses();

  /// Lấy chi tiết một khóa học theo ID
  /// Throws Exception nếu có lỗi
  Future<CourseEntity> getCourseDetail(String courseId);
}