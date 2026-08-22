// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'question_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

QuestionModel _$QuestionModelFromJson(Map<String, dynamic> json) =>
    QuestionModel(
      id: json['id'] as String?,
      head: json['head'] as String?,
      body: json['body'] as String?,
      answerHint: json['answerHint'] as String?,
      answerSteps: json['answerSteps'] as String?,
      answers: (json['answers'] as List<dynamic>?)
          ?.map((e) => AnswerModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$QuestionModelToJson(QuestionModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'head': instance.head,
      'body': instance.body,
      'answerHint': instance.answerHint,
      'answerSteps': instance.answerSteps,
      'answers': instance.answers,
    };

AnswerModel _$AnswerModelFromJson(Map<String, dynamic> json) => AnswerModel(
  id: json['id'] as String?,
  answer: json['answer'] as String?,
  isCorrect: json['isCorrect'] as bool?,
  letter: json['letter'] as String?,
  startAt: (json['startAt'] as num?)?.toInt(),
);

Map<String, dynamic> _$AnswerModelToJson(AnswerModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'answer': instance.answer,
      'letter': instance.letter,
      'isCorrect': instance.isCorrect,
      'startAt': instance.startAt,
    };
