// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'course_moderator_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CourseModeratorModel _$CourseModeratorModelFromJson(
  Map<String, dynamic> json,
) => CourseModeratorModel(
  id: json['id'] as String?,
  courseId: json['courseId'] as String?,
  teacherId: json['teacherId'] as String?,
  teacherName: json['teacherName'] as String?,
  teacherProfileImage: json['teacherProfileImage'] as String?,
  teacherPhone: json['teacherPhone'] as String?,
  teacherGender: json['teacherGender'] as String?,
  courseRoleId: json['courseRoleId'] as String?,
  courseRoleName: json['courseRoleName'] as String?,
  courseRoleDisplayName: json['courseRoleDisplayName'] as String?,
  isSystemRole: json['isSystemRole'] as bool?,
  permissions: (json['permissions'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  createdAt: json['createdAt'] as String?,
  updatedAt: json['updatedAt'] as String?,
);

Map<String, dynamic> _$CourseModeratorModelToJson(
  CourseModeratorModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'courseId': instance.courseId,
  'teacherId': instance.teacherId,
  'teacherName': instance.teacherName,
  'teacherProfileImage': instance.teacherProfileImage,
  'teacherPhone': instance.teacherPhone,
  'teacherGender': instance.teacherGender,
  'courseRoleId': instance.courseRoleId,
  'courseRoleName': instance.courseRoleName,
  'courseRoleDisplayName': instance.courseRoleDisplayName,
  'isSystemRole': instance.isSystemRole,
  'permissions': instance.permissions,
  'createdAt': instance.createdAt,
  'updatedAt': instance.updatedAt,
};

CourseModeratorsResponse _$CourseModeratorsResponseFromJson(
  Map<String, dynamic> json,
) => CourseModeratorsResponse(
  courseName: json['courseName'] as String?,
  moderators: (json['moderators'] as List<dynamic>?)
      ?.map((e) => CourseModeratorModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$CourseModeratorsResponseToJson(
  CourseModeratorsResponse instance,
) => <String, dynamic>{
  'courseName': instance.courseName,
  'moderators': instance.moderators,
};
