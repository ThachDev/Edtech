import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import '../models/course_model.dart';


abstract class CourseRemoteDataSource {
  Future<List<CourseModel>> getCourses();
  Future<CourseModel> getCourseDetail(String courseId);
}

class CourseRemoteDataSourceImpl implements CourseRemoteDataSource {
  final FirebaseFirestore firestore;
  final FirebaseStorage storage;

  CourseRemoteDataSourceImpl({
    required this.firestore,
    required this.storage,
  });

  @override
  Future<List<CourseModel>> getCourses() async {
    try {
      final querySnapshot = await firestore
          .collection('courses')
          .orderBy('createdAt', descending: true)
          .get();

      return querySnapshot.docs.map((doc) => CourseModel.fromFirestore(doc)).toList();
    } catch (e) {
      throw Exception('Failed to get courses: ${e.toString()}');
    }
  }

  @override
  Future<CourseModel> getCourseDetail(String courseId) async {
    try {
      final doc = await firestore.collection('courses').doc(courseId).get();

      if (!doc.exists) {
        throw Exception('Course not found');
      }

      return CourseModel.fromFirestore(doc);
    } catch (e) {
      throw Exception('Failed to get course detail: ${e.toString()}');
    }
  }
}