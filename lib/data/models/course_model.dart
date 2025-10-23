import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/course_entity.dart';

/// Model cho Course - extend từ Entity
class CourseModel extends CourseEntity {
  const CourseModel({
    required super.id,
    required super.title,
    required super.description,
    required super.price,
    required super.imageUrl,
    required super.teacherId,
    required super.teacherName,
    required super.createdAt,
    super.enrolledCount,
  });

  /// Tạo CourseModel từ Firebase Document
  factory CourseModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return CourseModel(
      id: doc.id,
      title: data['title'] ?? '',
      description: data['description'] ?? '',
      price: (data['price'] ?? 0).toDouble(),
      imageUrl: data['imageUrl'] ?? '',
      teacherId: data['teacherId'] ?? '',
      teacherName: data['teacherName'] ?? '',
      createdAt: (data['createdAt'] as Timestamp).toDate(),
      enrolledCount: data['enrolledCount'] ?? 0,
    );
  }

  /// Tạo CourseModel từ JSON
  factory CourseModel.fromJson(Map<String, dynamic> json) {
    return CourseModel(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      price: (json['price'] ?? 0).toDouble(),
      imageUrl: json['imageUrl'] ?? '',
      teacherId: json['teacherId'] ?? '',
      teacherName: json['teacherName'] ?? '',
      createdAt: DateTime.parse(json['createdAt']),
      enrolledCount: json['enrolledCount'] ?? 0,
    );
  }

  /// Convert sang Map để lưu vào Firestore
  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'description': description,
      'price': price,
      'imageUrl': imageUrl,
      'teacherId': teacherId,
      'teacherName': teacherName,
      'createdAt': Timestamp.fromDate(createdAt),
      'enrolledCount': enrolledCount,
    };
  }

  /// Convert từ Entity sang Model
  factory CourseModel.fromEntity(CourseEntity entity) {
    return CourseModel(
      id: entity.id,
      title: entity.title,
      description: entity.description,
      price: entity.price,
      imageUrl: entity.imageUrl,
      teacherId: entity.teacherId,
      teacherName: entity.teacherName,
      createdAt: entity.createdAt,
      enrolledCount: entity.enrolledCount,
    );
  }
}