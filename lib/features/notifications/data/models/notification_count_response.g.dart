// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_count_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GeneralInformationResponse _$GeneralInformationResponseFromJson(
  Map<String, dynamic> json,
) => GeneralInformationResponse(
  unnotifiedCount: (json['unnotifiedCount'] as num?)?.toInt(),
  unnotifiedCoursesCount: (json['unreadCourseNotificationsCount'] as num?)
      ?.toInt(),
  weeklyMissionsCountCompleted: (json['weeklyMissionsCountCompleted'] as num?)
      ?.toInt(),
  terms: (json['terms'] as List<dynamic>?)?.map((e) => e as String).toList(),
);

Map<String, dynamic> _$GeneralInformationResponseToJson(
  GeneralInformationResponse instance,
) => <String, dynamic>{
  'unnotifiedCount': instance.unnotifiedCount,
  'unreadCourseNotificationsCount': instance.unnotifiedCoursesCount,
  'weeklyMissionsCountCompleted': instance.weeklyMissionsCountCompleted,
  'terms': instance.terms,
};
