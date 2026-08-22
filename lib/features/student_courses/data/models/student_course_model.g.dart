// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student_course_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StudentCourseModel _$StudentCourseModelFromJson(Map<String, dynamic> json) =>
    StudentCourseModel(
      id: json['id'] as String?,
      name: json['name'] as String?,
      isArchived: json['isArchived'] as bool?,
      subject: json['subject'] == null
          ? null
          : SubjectModel.fromJson(json['subject'] as Map<String, dynamic>),
      studentList: (json['students'] as List<dynamic>?)
          ?.map((e) => SubscriberModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      startDate: json['startDate'] as String?,
      endDate: json['endDate'] as String?,
      code: json['code'] as String?,
      channel: json['channel'] == null
          ? null
          : ChannelModel.fromJson(json['channel'] as Map<String, dynamic>),
      studentCount: (json['studentCount'] as num?)?.toInt(),
      teacherName: json['teacherName'] as String?,
      teacherProfileImage: json['teacherProfileImage'] as String?,
    );

Map<String, dynamic> _$StudentCourseModelToJson(StudentCourseModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'isArchived': instance.isArchived,
      'subject': instance.subject,
      'students': instance.studentList,
      'startDate': instance.startDate,
      'endDate': instance.endDate,
      'code': instance.code,
      'channel': instance.channel,
      'studentCount': instance.studentCount,
      'teacherName': instance.teacherName,
      'teacherProfileImage': instance.teacherProfileImage,
    };
