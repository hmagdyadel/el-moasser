// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'divisions_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DivisionsModel _$DivisionsModelFromJson(Map<String, dynamic> json) =>
    DivisionsModel(
      id: json['id'] as String?,
      code: json['code'] as String?,
      descriptions: json['descriptions'] == null
          ? null
          : Name.fromJson(json['descriptions'] as Map<String, dynamic>),
      metaData: json['metadata'] == null
          ? null
          : MetaDataModel.fromJson(json['metadata'] as Map<String, dynamic>),
    )..parentId = json['parentId'] as String?;

Map<String, dynamic> _$DivisionsModelToJson(DivisionsModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'code': instance.code,
      'descriptions': instance.descriptions,
      'parentId': instance.parentId,
      'metadata': instance.metaData,
    };

MetaDataModel _$MetaDataModelFromJson(Map<String, dynamic> json) =>
    MetaDataModel(
      stagesList: (json['applicableStages'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      system: json['system'] as String?,
    );

Map<String, dynamic> _$MetaDataModelToJson(MetaDataModel instance) =>
    <String, dynamic>{
      'applicableStages': instance.stagesList,
      'system': instance.system,
    };
