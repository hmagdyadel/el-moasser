// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reels_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReelsResponse _$ReelsResponseFromJson(Map<String, dynamic> json) =>
    ReelsResponse(
      items: (json['items'] as List<dynamic>?)
          ?.map((e) => ReelsModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      meta: json['meta'] == null
          ? null
          : MetaDataModel.fromJson(json['meta'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ReelsResponseToJson(ReelsResponse instance) =>
    <String, dynamic>{'items': instance.items, 'meta': instance.meta};

ReelsModel _$ReelsModelFromJson(Map<String, dynamic> json) => ReelsModel(
  id: json['id'] as String?,
  code: json['code'] as String?,
  title: json['title'] as String?,
  description: json['description'] as String?,
  buttonConfig: json['buttonConfig'] == null
      ? null
      : ButtonConfigModel.fromJson(
          json['buttonConfig'] as Map<String, dynamic>,
        ),
  videoUrl: json['videoUrl'] as String?,
  thumbnailUrl: json['thumbnailUrl'] as String?,
  isViewed: json['isViewed'] as bool?,
);

Map<String, dynamic> _$ReelsModelToJson(ReelsModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'code': instance.code,
      'buttonConfig': instance.buttonConfig,
      'videoUrl': instance.videoUrl,
      'thumbnailUrl': instance.thumbnailUrl,
      'isViewed': instance.isViewed,
    };

MetaDataModel _$MetaDataModelFromJson(Map<String, dynamic> json) =>
    MetaDataModel(
      currentPage: (json['currentPage'] as num?)?.toInt(),
      totalPages: (json['totalPages'] as num?)?.toInt(),
      perPage: (json['perPage'] as num?)?.toInt(),
      totalCount: (json['totalCount'] as num?)?.toInt(),
      nextPage: (json['nextPage'] as num?)?.toInt(),
      previousPage: (json['previousPage'] as num?)?.toInt(),
      lastPage: (json['lastPage'] as num?)?.toInt(),
    );

Map<String, dynamic> _$MetaDataModelToJson(MetaDataModel instance) =>
    <String, dynamic>{
      'currentPage': instance.currentPage,
      'totalPages': instance.totalPages,
      'perPage': instance.perPage,
      'totalCount': instance.totalCount,
      'nextPage': instance.nextPage,
      'previousPage': instance.previousPage,
      'lastPage': instance.lastPage,
    };

ButtonConfigModel _$ButtonConfigModelFromJson(Map<String, dynamic> json) =>
    ButtonConfigModel(
      title: json['title'] as String?,
      actionUrl: json['actionUrl'] as String?,
      modelId: json['modelId'] as String?,
      buttonTypeId: (json['buttonTypeId'] as num?)?.toInt(),
      isInternal: json['isInternal'] as bool?,
    );

Map<String, dynamic> _$ButtonConfigModelToJson(ButtonConfigModel instance) =>
    <String, dynamic>{
      'title': instance.title,
      'actionUrl': instance.actionUrl,
      'modelId': instance.modelId,
      'buttonTypeId': instance.buttonTypeId,
      'isInternal': instance.isInternal,
    };
