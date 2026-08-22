// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quiz_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

QuizResponse _$QuizResponseFromJson(Map<String, dynamic> json) => QuizResponse(
  submissionId: json['submissionId'] as String?,
  quizId: json['quizId'] as String?,
  quizName: json['quizName'] as String?,
  dueDate: json['dueDate'] as String?,
  questions: (json['questions'] as List<dynamic>?)
      ?.map((e) => QuestionModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  metadata: json['metadata'] == null
      ? null
      : QuizMetaDataModel.fromJson(json['metadata'] as Map<String, dynamic>),
);

Map<String, dynamic> _$QuizResponseToJson(QuizResponse instance) =>
    <String, dynamic>{
      'submissionId': instance.submissionId,
      'quizId': instance.quizId,
      'quizName': instance.quizName,
      'dueDate': instance.dueDate,
      'questions': instance.questions,
      'metadata': instance.metadata,
    };

QuizMetaDataModel _$QuizMetaDataModelFromJson(Map<String, dynamic> json) =>
    QuizMetaDataModel(
      duration: (json['duration'] as num?)?.toInt(),
      freeAttempts: (json['freeAttempts'] as num?)?.toInt(),
      deductionPoints: (json['deductionPoints'] as num?)?.toInt(),
    );

Map<String, dynamic> _$QuizMetaDataModelToJson(QuizMetaDataModel instance) =>
    <String, dynamic>{
      'duration': instance.duration,
      'freeAttempts': instance.freeAttempts,
      'deductionPoints': instance.deductionPoints,
    };
