// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'teacher_courses.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TeacherCoursesModel _$TeacherCoursesModelFromJson(Map<String, dynamic> json) =>
    TeacherCoursesModel(
      id: json['id'] as String?,
      name: json['name'] as String?,
      isArchived: json['isArchived'] as bool?,
      isSelected: json['isSelected'] as bool? ?? false,
      subject: json['subject'] == null
          ? null
          : SubjectModel.fromJson(json['subject'] as Map<String, dynamic>),
      studentList: (json['students'] as List<dynamic>?)
          ?.map((e) => SubscriberModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      startDate: json['startDate'] as String?,
      endDate: json['endDate'] as String?,
      subjectId: json['subjectId'] as String?,
      subjectName: json['subjectName'] as String?,
      code: json['code'] as String?,
      channel: json['channel'] == null
          ? null
          : ChannelModel.fromJson(json['channel'] as Map<String, dynamic>),
      unreadNotificationsCount: (json['unreadNotificationsCount'] as num?)
          ?.toInt(),
    );

Map<String, dynamic> _$TeacherCoursesModelToJson(
  TeacherCoursesModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'isArchived': instance.isArchived,
  'isSelected': instance.isSelected,
  'subject': instance.subject,
  'subjectId': instance.subjectId,
  'subjectName': instance.subjectName,
  'students': instance.studentList,
  'startDate': instance.startDate,
  'endDate': instance.endDate,
  'code': instance.code,
  'channel': instance.channel,
  'unreadNotificationsCount': instance.unreadNotificationsCount,
};
