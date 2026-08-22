// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'grades_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GradesModel _$GradesModelFromJson(Map<String, dynamic> json) => GradesModel(
  id: json['id'] as String?,
  code: json['code'] as String?,
  descriptions: json['descriptions'] == null
      ? null
      : Name.fromJson(json['descriptions'] as Map<String, dynamic>),
  metaData: json['metadata'] == null
      ? null
      : MetaDataModel.fromJson(json['metadata'] as Map<String, dynamic>),
)..parentId = json['parentId'] as String?;

Map<String, dynamic> _$GradesModelToJson(GradesModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'code': instance.code,
      'descriptions': instance.descriptions,
      'parentId': instance.parentId,
      'metadata': instance.metaData,
    };

MetaDataModel _$MetaDataModelFromJson(Map<String, dynamic> json) =>
    MetaDataModel(
      systemList: (json['systems'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$MetaDataModelToJson(MetaDataModel instance) =>
    <String, dynamic>{'systems': instance.systemList};
