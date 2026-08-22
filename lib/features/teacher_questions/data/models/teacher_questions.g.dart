// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'teacher_questions.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TeacherQuestionResponse _$TeacherQuestionResponseFromJson(
  Map<String, dynamic> json,
) => TeacherQuestionResponse(
  questionList: (json['items'] as List<dynamic>?)
      ?.map((e) => TeacherQuestionModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  totalCount: (json['totalCount'] as num?)?.toInt(),
  pageSize: (json['pageSize'] as num?)?.toInt(),
  pageNumber: (json['pageNumber'] as num?)?.toInt(),
);

Map<String, dynamic> _$TeacherQuestionResponseToJson(
  TeacherQuestionResponse instance,
) => <String, dynamic>{
  'items': instance.questionList,
  'totalCount': instance.totalCount,
  'pageNumber': instance.pageNumber,
  'pageSize': instance.pageSize,
};
