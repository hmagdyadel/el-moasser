// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'send_exam_args.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SendExamArgs _$SendExamArgsFromJson(Map<String, dynamic> json) => SendExamArgs(
  name: json['name'] as String,
  description: json['description'] as String,
  isRandomize: json['isRandomize'] as bool,
  isDraft: json['isDraft'] as bool,
  contentQuestions: (json['contentQuestions'] as List<dynamic>?)
      ?.map((e) => e as Map<String, dynamic>)
      .toList(),
  questions: (json['questions'] as List<dynamic>?)
      ?.map((e) => e as Map<String, dynamic>)
      .toList(),
  courseIds: (json['courseIds'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  numberOfDays: (json['numberOfDays'] as num?)?.toInt(),
  startDate: json['startDate'] as String?,
  dueDate: json['dueDate'] as String?,
);

Map<String, dynamic> _$SendExamArgsToJson(SendExamArgs instance) =>
    <String, dynamic>{
      'name': instance.name,
      'description': instance.description,
      'isRandomize': instance.isRandomize,
      'isDraft': instance.isDraft,
      'contentQuestions': ?instance.contentQuestions,
      'questions': ?instance.questions,
      'courseIds': ?instance.courseIds,
      'numberOfDays': ?instance.numberOfDays,
      'startDate': ?instance.startDate,
      'dueDate': ?instance.dueDate,
    };
