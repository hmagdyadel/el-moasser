// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stage_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StageModel _$StageModelFromJson(Map<String, dynamic> json) => StageModel(
  id: json['id'] as String?,
  code: json['code'] as String?,
  descriptions: json['descriptions'] == null
      ? null
      : Name.fromJson(json['descriptions'] as Map<String, dynamic>),
);

Map<String, dynamic> _$StageModelToJson(StageModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'code': instance.code,
      'descriptions': instance.descriptions,
    };
