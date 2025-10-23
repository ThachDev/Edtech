import 'package:equatable/equatable.dart';

/// Entity đại diện cho Course trong domain layer
class CourseEntity extends Equatable {
  final String id;
  final String title;
  final String description;
  final double price;
  final String imageUrl;
  final String teacherId;
  final String teacherName;
  final DateTime createdAt;
  final int enrolledCount;

  const CourseEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.teacherId,
    required this.teacherName,
    required this.createdAt,
    this.enrolledCount = 0,
  });

  @override
  List<Object?> get props => [
    id,
    title,
    description,
    price,
    imageUrl,
    teacherId,
    teacherName,
    createdAt,
    enrolledCount,
  ];
}