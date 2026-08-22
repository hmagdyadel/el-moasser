import 'package:json_annotation/json_annotation.dart';
import 'homework_model.dart';

part 'homework_students_response.g.dart';

@JsonSerializable()
class HomeworkStudentsResponse {
  final String? courseName;
  final String? courseCode;
  final int? totalStudentsCount;
  final int? newCount;
  final int? receivedCount;
  final int? seenCount;
  final int? respondCount;
  final List<StudentHomeworkModel>? students;

  HomeworkStudentsResponse({
    this.courseName,
    this.courseCode,
    this.totalStudentsCount,
    this.newCount,
    this.receivedCount,
    this.seenCount,
    this.respondCount,
    this.students,
  });

  factory HomeworkStudentsResponse.fromJson(Map<String, dynamic> json) =>
      _$HomeworkStudentsResponseFromJson(json);

  Map<String, dynamic> toJson() => _$HomeworkStudentsResponseToJson(this);
}
