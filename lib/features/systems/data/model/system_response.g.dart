// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'system_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SystemsModel _$SystemsModelFromJson(Map<String, dynamic> json) => SystemsModel(
  id: json['id'] as String?,
  code: json['code'] as String?,
  descriptions: json['descriptions'] == null
      ? null
      : Name.fromJson(json['descriptions'] as Map<String, dynamic>),
  metaData: json['metadata'] == null
      ? null
      : MetaDataModel.fromJson(json['metadata'] as Map<String, dynamic>),
)..parentId = json['parentId'] as String?;

Map<String, dynamic> _$SystemsModelToJson(SystemsModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'code': instance.code,
      'descriptions': instance.descriptions,
      'parentId': instance.parentId,
      'metadata': instance.metaData,
    };

MetaDataModel _$MetaDataModelFromJson(Map<String, dynamic> json) =>
    MetaDataModel(
      divisionsList: (json['divisions'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$MetaDataModelToJson(MetaDataModel instance) =>
    <String, dynamic>{'divisions': instance.divisionsList};
