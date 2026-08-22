// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'guest_login_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GuestLoginModel _$GuestLoginModelFromJson(Map<String, dynamic> json) =>
    GuestLoginModel(
      deviceId: json['deviceId'] as String?,
      educationTypeId: json['educationTypeId'] as String?,
      gradeId: json['gradeId'] as String?,
      divisionId: json['divisionId'] as String?,
    );

Map<String, dynamic> _$GuestLoginModelToJson(GuestLoginModel instance) =>
    <String, dynamic>{
      'deviceId': ?instance.deviceId,
      'educationTypeId': ?instance.educationTypeId,
      'gradeId': ?instance.gradeId,
      'divisionId': ?instance.divisionId,
    };
