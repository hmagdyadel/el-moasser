// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'teacher_courses_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TeacherCoursesResponse _$TeacherCoursesResponseFromJson(
  Map<String, dynamic> json,
) => TeacherCoursesResponse(
  currentCourseList: (json['currentCourseList'] as List<dynamic>?)
      ?.map((e) => TeacherCoursesModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  archivedCoursesList: (json['archivedCoursesList'] as List<dynamic>?)
      ?.map((e) => TeacherCoursesModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$TeacherCoursesResponseToJson(
  TeacherCoursesResponse instance,
) => <String, dynamic>{
  'currentCourseList': instance.currentCourseList,
  'archivedCoursesList': instance.archivedCoursesList,
};
