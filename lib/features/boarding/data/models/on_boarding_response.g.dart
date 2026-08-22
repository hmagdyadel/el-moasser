// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'on_boarding_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OnBoardingModel _$OnBoardingModelFromJson(Map<String, dynamic> json) =>
    OnBoardingModel(
      id: json['id'] as String?,
      code: json['code'] as String?,
      descriptions: json['descriptions'] == null
          ? null
          : Name.fromJson(json['descriptions'] as Map<String, dynamic>),
      parentId: json['parentId'] as String?,
      metadata: json['metadata'] == null
          ? null
          : OnBoardingMetadata.fromJson(
              json['metadata'] as Map<String, dynamic>,
            ),
      active: json['active'] as bool?,
    );

Map<String, dynamic> _$OnBoardingModelToJson(OnBoardingModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'code': instance.code,
      'descriptions': instance.descriptions,
      'parentId': instance.parentId,
      'metadata': instance.metadata,
      'active': instance.active,
    };

OnBoardingMetadata _$OnBoardingMetadataFromJson(Map<String, dynamic> json) =>
    OnBoardingMetadata(
      appId: (json['appId'] as num?)?.toInt(),
      imagePath: json['imagePath'] as String?,
      description: json['description'] == null
          ? null
          : Name.fromJson(json['description'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$OnBoardingMetadataToJson(OnBoardingMetadata instance) =>
    <String, dynamic>{
      'appId': instance.appId,
      'imagePath': instance.imagePath,
      'description': instance.description,
    };
