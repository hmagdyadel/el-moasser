// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_homework_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateHomeworkRequest _$CreateHomeworkRequestFromJson(
  Map<String, dynamic> json,
) => CreateHomeworkRequest(
  courseIds: (json['courseIds'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  name: json['name'] as String,
  description: json['description'] as String,
  startDate: json['startDate'] as String?,
  numberOfDays: (json['numberOfDays'] as num).toInt(),
  isDraft: json['isDraft'] as bool,
);

Map<String, dynamic> _$CreateHomeworkRequestToJson(
  CreateHomeworkRequest instance,
) => <String, dynamic>{
  'courseIds': instance.courseIds,
  'name': instance.name,
  'description': instance.description,
  'startDate': instance.startDate,
  'numberOfDays': instance.numberOfDays,
  'isDraft': instance.isDraft,
};
