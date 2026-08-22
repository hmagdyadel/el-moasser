// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_info_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AppInfoModel _$AppInfoModelFromJson(Map<String, dynamic> json) => AppInfoModel(
  id: json['id'] as String?,
  code: json['code'] as String?,
  descriptions: json['descriptions'] == null
      ? null
      : Name.fromJson(json['descriptions'] as Map<String, dynamic>),
  parentId: json['parentId'] as String?,
  metadata: json['metadata'] == null
      ? null
      : AppInfoMetaDataModel.fromJson(json['metadata'] as Map<String, dynamic>),
  active: json['active'] as bool?,
);

Map<String, dynamic> _$AppInfoModelToJson(AppInfoModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'code': instance.code,
      'descriptions': instance.descriptions,
      'parentId': instance.parentId,
      'metadata': instance.metadata,
      'active': instance.active,
    };

AppInfoMetaDataModel _$AppInfoMetaDataModelFromJson(
  Map<String, dynamic> json,
) => AppInfoMetaDataModel(
  appStatus: json['appStatus'] as bool?,
  appVersion: json['appVersion'] as String?,
  appUpdate: json['appUpdate'] as bool?,
  majorUpdate: json['majorUpdate'] as bool?,
  userBan: json['userBan'] as bool?,
  isVerified: json['isVerified'] as bool?,
  eraseData: json['forceLogout'] as bool?,
  offer: json['offer'] == null
      ? null
      : OfferModel.fromJson(json['offer'] as Map<String, dynamic>),
);

Map<String, dynamic> _$AppInfoMetaDataModelToJson(
  AppInfoMetaDataModel instance,
) => <String, dynamic>{
  'appStatus': instance.appStatus,
  'appVersion': instance.appVersion,
  'majorUpdate': instance.majorUpdate,
  'appUpdate': instance.appUpdate,
  'forceLogout': instance.eraseData,
  'userBan': instance.userBan,
  'isVerified': instance.isVerified,
  'offer': instance.offer,
};

OfferModel _$OfferModelFromJson(Map<String, dynamic> json) => OfferModel(
  description: json['description'] == null
      ? null
      : Name.fromJson(json['description'] as Map<String, dynamic>),
  link: json['link'] as String?,
  type: json['type'] as String?,
  isInternal: json['isInternal'] as bool?,
  id: json['id'] as String?,
  key: json['key'] == null
      ? null
      : Name.fromJson(json['key'] as Map<String, dynamic>),
);

Map<String, dynamic> _$OfferModelToJson(OfferModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'key': instance.key,
      'description': instance.description,
      'link': instance.link,
      'type': instance.type,
      'isInternal': instance.isInternal,
    };
