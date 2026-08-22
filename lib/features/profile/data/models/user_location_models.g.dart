// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_location_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserGovernoateModel _$UserGovernoateModelFromJson(Map<String, dynamic> json) =>
    UserGovernoateModel(
      id: json['id'] as String?,
      code: json['code'] as String?,
      descriptions: json['descriptions'] == null
          ? null
          : Name.fromJson(json['descriptions'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$UserGovernoateModelToJson(
  UserGovernoateModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'code': instance.code,
  'descriptions': instance.descriptions,
};

UserDirectorateModel _$UserDirectorateModelFromJson(
  Map<String, dynamic> json,
) => UserDirectorateModel(
  id: json['id'] as String?,
  code: json['code'] as String?,
  descriptions: json['descriptions'] == null
      ? null
      : Name.fromJson(json['descriptions'] as Map<String, dynamic>),
);

Map<String, dynamic> _$UserDirectorateModelToJson(
  UserDirectorateModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'code': instance.code,
  'descriptions': instance.descriptions,
};

UserSchoolModel _$UserSchoolModelFromJson(Map<String, dynamic> json) =>
    UserSchoolModel(
      id: json['id'] as String?,
      code: json['code'] as String?,
      descriptions: json['descriptions'] == null
          ? null
          : Name.fromJson(json['descriptions'] as Map<String, dynamic>),
      schoolName: json['schoolName'] as String?,
    );

Map<String, dynamic> _$UserSchoolModelToJson(UserSchoolModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'code': instance.code,
      'descriptions': instance.descriptions,
      'schoolName': instance.schoolName,
    };
