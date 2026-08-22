import 'package:freezed_annotation/freezed_annotation.dart';

part 'course_moderator_model.g.dart';

@JsonSerializable()
class CourseModeratorModel {
  String? id;
  String? courseId;
  String? teacherId;
  String? teacherName;
  String? teacherProfileImage;
  String? teacherPhone;
  String? teacherGender;
  String? courseRoleId;
  String? courseRoleName;
  String? courseRoleDisplayName;
  bool? isSystemRole;
  List<String>? permissions;
  String? createdAt;
  String? updatedAt;

  CourseModeratorModel({
    this.id,
    this.courseId,
    this.teacherId,
    this.teacherName,
    this.teacherProfileImage,
    this.teacherPhone,
    this.teacherGender,
    this.courseRoleId,
    this.courseRoleName,
    this.courseRoleDisplayName,
    this.isSystemRole,
    this.permissions,
    this.createdAt,
    this.updatedAt,
  });

  factory CourseModeratorModel.fromJson(Map<String, dynamic> json) =>
      _$CourseModeratorModelFromJson(json);

  Map<String, dynamic> toJson() => _$CourseModeratorModelToJson(this);
}

@JsonSerializable()
class CourseModeratorsResponse {
  String? courseName;
  List<CourseModeratorModel>? moderators;

  CourseModeratorsResponse({this.courseName, this.moderators});

  factory CourseModeratorsResponse.fromJson(Map<String, dynamic> json) =>
      _$CourseModeratorsResponseFromJson(json);

  Map<String, dynamic> toJson() => _$CourseModeratorsResponseToJson(this);
}
