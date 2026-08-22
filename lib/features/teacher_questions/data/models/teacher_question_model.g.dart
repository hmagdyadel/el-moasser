// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'teacher_question_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TeacherQuestionModel _$TeacherQuestionModelFromJson(
  Map<String, dynamic> json,
) => TeacherQuestionModel(
  id: json['id'] as String?,
  choicesList: (json['answers'] as List<dynamic>?)
      ?.map((e) => ChoiceModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  isSelected: json['isSelected'] as bool? ?? false,
  body: json['body'] as String?,
  answerHint: json['answerHint'] as String?,
  duration: (json['duration'] as num?)?.toInt(),
  head: json['head'] as String?,
  keywords: json['keywords'] as String?,
  order: (json['order'] as num?)?.toInt() ?? 0,
  level: (json['level'] as num?)?.toInt(),
  degree: (json['degree'] as num?)?.toInt(),
);

Map<String, dynamic> _$TeacherQuestionModelToJson(
  TeacherQuestionModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'order': instance.order,
  'head': instance.head,
  'body': instance.body,
  'answerHint': instance.answerHint,
  'keywords': instance.keywords,
  'duration': instance.duration,
  'level': instance.level,
  'degree': instance.degree,
  'answers': instance.choicesList,
  'isSelected': instance.isSelected,
};

ChoiceModel _$ChoiceModelFromJson(Map<String, dynamic> json) => ChoiceModel(
  id: json['id'] as String?,
  sortOrder: (json['sortOrder'] as num?)?.toInt(),
  answer: json['answer'] as String?,
  isCorrect: json['isCorrect'] as bool,
);

Map<String, dynamic> _$ChoiceModelToJson(ChoiceModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'answer': instance.answer,
      'isCorrect': instance.isCorrect,
      'sortOrder': instance.sortOrder,
    };
