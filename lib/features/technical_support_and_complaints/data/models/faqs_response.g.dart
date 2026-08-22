// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'faqs_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FaqsResponse _$FaqsResponseFromJson(Map<String, dynamic> json) => FaqsResponse(
  id: json['id'] as String?,
  questionAr: json['questionAr'] as String?,
  questionEn: json['questionEn'] as String?,
  answerAr: json['answerAr'] as String?,
  answerEn: json['answerEn'] as String?,
);

Map<String, dynamic> _$FaqsResponseToJson(FaqsResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'questionAr': instance.questionAr,
      'questionEn': instance.questionEn,
      'answerAr': instance.answerAr,
      'answerEn': instance.answerEn,
    };
