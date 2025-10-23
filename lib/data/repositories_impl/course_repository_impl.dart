import '../../domain/entities/course_entity.dart';
import '../../domain/repositories/course_repository.dart';
import '../datasources/course_remote_datasource.dart';

/// Implementation của Course Repository
class CourseRepositoryImpl implements CourseRepository {
  final CourseRemoteDataSource remoteDataSource;

  CourseRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<CourseEntity>> getCourses() async {
    try {
      final courses = await remoteDataSource.getCourses();
      return courses;
    } catch (e) {
      throw Exception('Không thể tải danh sách khóa học: ${e.toString()}');
    }
  }

  @override
  Future<CourseEntity> getCourseDetail(String courseId) async {
    try {
      final course = await remoteDataSource.getCourseDetail(courseId);
      return course;
    } catch (e) {
      throw Exception('Không thể tải chi tiết khóa học: ${e.toString()}');
    }
  }
}