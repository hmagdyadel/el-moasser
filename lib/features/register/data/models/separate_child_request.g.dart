// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'separate_child_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SeparateChildRequest _$SeparateChildRequestFromJson(
  Map<String, dynamic> json,
) => SeparateChildRequest(
  email: json['email'] as String?,
  phoneNumber: json['phoneNumber'] as String?,
  password: json['password'] as String?,
);

Map<String, dynamic> _$SeparateChildRequestToJson(
  SeparateChildRequest instance,
) => <String, dynamic>{
  'email': ?instance.email,
  'phoneNumber': ?instance.phoneNumber,
  'password': ?instance.password,
};
