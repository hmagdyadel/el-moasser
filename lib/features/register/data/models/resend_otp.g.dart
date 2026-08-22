// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'resend_otp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResentOTPModel _$ResentOTPModelFromJson(Map<String, dynamic> json) =>
    ResentOTPModel(
      userId: json['userId'] as String?,
      phoneNumber: json['phoneNumber'] as String?,
    );

Map<String, dynamic> _$ResentOTPModelToJson(ResentOTPModel instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'phoneNumber': instance.phoneNumber,
    };
