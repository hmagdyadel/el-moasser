// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'learning_object_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LOSLibraryResponse _$LOSLibraryResponseFromJson(Map<String, dynamic> json) =>
    LOSLibraryResponse(
      learningObjectList: (json['items'] as List<dynamic>?)
          ?.map((e) => LearningObjectModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      totalCount: (json['totalCount'] as num?)?.toInt(),
      learningObjectTypes: (json['types'] as List<dynamic>?)
          ?.map((e) => LosType.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$LOSLibraryResponseToJson(LOSLibraryResponse instance) =>
    <String, dynamic>{
      'items': instance.learningObjectList,
      'totalCount': instance.totalCount,
      'types': instance.learningObjectTypes,
    };
