// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'governorates_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GovernoratesModel _$GovernoratesModelFromJson(Map<String, dynamic> json) =>
    GovernoratesModel(
      id: json['id'] as String?,
      code: json['code'] as String?,
      descriptions: json['descriptions'] == null
          ? null
          : Name.fromJson(json['descriptions'] as Map<String, dynamic>),
      parentId: json['parentId'] as String?,
    );

Map<String, dynamic> _$GovernoratesModelToJson(GovernoratesModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'code': instance.code,
      'descriptions': instance.descriptions,
      'parentId': instance.parentId,
    };
