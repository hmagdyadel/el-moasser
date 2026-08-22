// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'edit_homework_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EditHomeworkRequest _$EditHomeworkRequestFromJson(Map<String, dynamic> json) =>
    EditHomeworkRequest(
      courseId: json['courseId'] as String?,
      name: json['name'] as String,
      description: json['description'] as String,
      startDate: json['startDate'] as String?,
      numberOfDays: (json['numberOfDays'] as num).toInt(),
      isDraft: json['isDraft'] as bool,
      isArchived: json['isArchived'] as bool? ?? false,
      isDeleted: json['isDeleted'] as bool? ?? false,
    );

Map<String, dynamic> _$EditHomeworkRequestToJson(
  EditHomeworkRequest instance,
) => <String, dynamic>{
  'courseId': instance.courseId,
  'name': instance.name,
  'description': instance.description,
  'startDate': instance.startDate,
  'numberOfDays': instance.numberOfDays,
  'isDraft': instance.isDraft,
  'isArchived': instance.isArchived,
  'isDeleted': instance.isDeleted,
};
