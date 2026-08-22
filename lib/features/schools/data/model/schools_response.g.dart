// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'schools_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SchoolsModel _$SchoolsModelFromJson(Map<String, dynamic> json) => SchoolsModel(
  id: json['id'] as String?,
  code: json['code'] as String?,
  descriptions: json['descriptions'] == null
      ? null
      : Name.fromJson(json['descriptions'] as Map<String, dynamic>),
  parentId: json['parentId'] as String?,
);

Map<String, dynamic> _$SchoolsModelToJson(SchoolsModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'code': instance.code,
      'descriptions': instance.descriptions,
      'parentId': instance.parentId,
    };
