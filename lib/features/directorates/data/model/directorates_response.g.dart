// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'directorates_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DirectoratesModel _$DirectoratesModelFromJson(Map<String, dynamic> json) =>
    DirectoratesModel(
      id: json['id'] as String?,
      code: json['code'] as String?,
      descriptions: json['descriptions'] == null
          ? null
          : Name.fromJson(json['descriptions'] as Map<String, dynamic>),
      parentId: json['parentId'] as String?,
    );

Map<String, dynamic> _$DirectoratesModelToJson(DirectoratesModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'code': instance.code,
      'descriptions': instance.descriptions,
      'parentId': instance.parentId,
    };
