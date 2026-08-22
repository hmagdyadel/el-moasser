// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'avatar_assets_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AvatarAssetsModel _$AvatarAssetsModelFromJson(
  Map<String, dynamic> json,
) => AvatarAssetsModel(
  hairList: (json['hairList'] as List<dynamic>?)
      ?.map((e) => AvatarAssetsComponent.fromJson(e as Map<String, dynamic>))
      .toList(),
  faceList: (json['faceList'] as List<dynamic>?)
      ?.map((e) => AvatarAssetsComponent.fromJson(e as Map<String, dynamic>))
      .toList(),
  accessoriesList: (json['accessoriesList'] as List<dynamic>?)
      ?.map((e) => AvatarAssetsComponent.fromJson(e as Map<String, dynamic>))
      .toList(),
  skinList: (json['skinList'] as List<dynamic>?)
      ?.map((e) => AvatarAssetsComponent.fromJson(e as Map<String, dynamic>))
      .toList(),
  eyesList: (json['eyesList'] as List<dynamic>?)
      ?.map((e) => AvatarAssetsComponent.fromJson(e as Map<String, dynamic>))
      .toList(),
  clothList: (json['clothList'] as List<dynamic>?)
      ?.map((e) => AvatarAssetsComponent.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$AvatarAssetsModelToJson(AvatarAssetsModel instance) =>
    <String, dynamic>{
      'hairList': instance.hairList,
      'faceList': instance.faceList,
      'accessoriesList': instance.accessoriesList,
      'skinList': instance.skinList,
      'eyesList': instance.eyesList,
      'clothList': instance.clothList,
    };

AvatarAssetsComponent _$AvatarAssetsComponentFromJson(
  Map<String, dynamic> json,
) => AvatarAssetsComponent(
  id: json['id'] as String?,
  avatarPath: json['avatarPath'] as String?,
);

Map<String, dynamic> _$AvatarAssetsComponentToJson(
  AvatarAssetsComponent instance,
) => <String, dynamic>{'id': instance.id, 'avatarPath': instance.avatarPath};
