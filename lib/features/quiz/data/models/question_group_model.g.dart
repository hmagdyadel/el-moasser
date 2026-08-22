// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'question_group_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

QuestionGroupModel _$QuestionGroupModelFromJson(Map<String, dynamic> json) =>
    QuestionGroupModel(
      stopAt: (json['stopAt'] as num?)?.toInt(),
      backTo: (json['backTo'] as num?)?.toInt(),
      required: json['required'] as bool?,
      branchingQuestion: json['branchingQuestion'] as bool?,
      questions: (json['questions'] as List<dynamic>?)
          ?.map((e) => QuestionModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$QuestionGroupModelToJson(QuestionGroupModel instance) =>
    <String, dynamic>{
      'stopAt': instance.stopAt,
      'backTo': instance.backTo,
      'required': instance.required,
      'branchingQuestion': instance.branchingQuestion,
      'questions': instance.questions,
    };
