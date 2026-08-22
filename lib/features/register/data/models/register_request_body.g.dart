// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'register_request_body.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RegisterRequestBody _$RegisterRequestBodyFromJson(Map<String, dynamic> json) =>
    RegisterRequestBody(
      email: json['email'] as String?,
      username: json['username'] as String?,
      phoneNumber: json['phoneNumber'] as String?,
      password: json['password'] as String?,
      gender: json['gender'] as String?,
      userType: json['userType'] as String?,
      userCode: json['userCode'] as String?,
      referralCode: json['referralCode'] as String?,
      externalCode: json['externalCode'] as String?,
      dateOfBirth: json['dateOfBirth'] as String?,
      gradeId: json['gradeId'] as String?,
      firstName: json['firstName'] as String?,
      lastName: json['lastName'] as String?,
      profilePictureUrl: json['profilePictureUrl'] as String?,
      educationTypeId: json['educationTypeId'] as String?,
      divisionId: json['divisionId'] as String?,
      provider: json['provider'] as String?,
      idProvider: json['idProvider'] as String?,
      accessTokenProvider: json['accessTokenProvider'] as String?,
      deviceId: json['deviceId'] as String?,
      userId: json['userId'] as String?,
    );

Map<String, dynamic> _$RegisterRequestBodyToJson(
  RegisterRequestBody instance,
) => <String, dynamic>{
  'email': ?instance.email,
  'username': ?instance.username,
  'phoneNumber': ?instance.phoneNumber,
  'password': ?instance.password,
  'gender': ?instance.gender,
  'userType': ?instance.userType,
  'userCode': ?instance.userCode,
  'referralCode': ?instance.referralCode,
  'externalCode': ?instance.externalCode,
  'dateOfBirth': ?instance.dateOfBirth,
  'gradeId': ?instance.gradeId,
  'educationTypeId': ?instance.educationTypeId,
  'firstName': ?instance.firstName,
  'lastName': ?instance.lastName,
  'divisionId': ?instance.divisionId,
  'provider': ?instance.provider,
  'idProvider': ?instance.idProvider,
  'accessTokenProvider': ?instance.accessTokenProvider,
  'deviceId': ?instance.deviceId,
  'userId': ?instance.userId,
  'profilePictureUrl': ?instance.profilePictureUrl,
};
