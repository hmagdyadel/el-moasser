// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'check_otp_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CheckOtpRequest _$CheckOtpRequestFromJson(Map<String, dynamic> json) =>
    CheckOtpRequest(
      identifier: json['identifier'] as String?,
      otpCode: json['otpCode'] as String?,
    );

Map<String, dynamic> _$CheckOtpRequestToJson(CheckOtpRequest instance) =>
    <String, dynamic>{
      'identifier': instance.identifier,
      'otpCode': instance.otpCode,
    };
