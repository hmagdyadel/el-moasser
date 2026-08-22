// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'homework_students_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HomeworkStudentsResponse _$HomeworkStudentsResponseFromJson(
  Map<String, dynamic> json,
) => HomeworkStudentsResponse(
  courseName: json['courseName'] as String?,
  courseCode: json['courseCode'] as String?,
  totalStudentsCount: (json['totalStudentsCount'] as num?)?.toInt(),
  newCount: (json['newCount'] as num?)?.toInt(),
  receivedCount: (json['receivedCount'] as num?)?.toInt(),
  seenCount: (json['seenCount'] as num?)?.toInt(),
  respondCount: (json['respondCount'] as num?)?.toInt(),
  students: (json['students'] as List<dynamic>?)
      ?.map((e) => StudentHomeworkModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$HomeworkStudentsResponseToJson(
  HomeworkStudentsResponse instance,
) => <String, dynamic>{
  'courseName': instance.courseName,
  'courseCode': instance.courseCode,
  'totalStudentsCount': instance.totalStudentsCount,
  'newCount': instance.newCount,
  'receivedCount': instance.receivedCount,
  'seenCount': instance.seenCount,
  'respondCount': instance.respondCount,
  'students': instance.students,
};
