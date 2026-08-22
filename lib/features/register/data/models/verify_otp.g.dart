// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'verify_otp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VerifyOtpRequestBody _$VerifyOtpRequestBodyFromJson(
  Map<String, dynamic> json,
) => VerifyOtpRequestBody(
  phoneNumber: json['phoneNumber'] as String?,
  otpCode: json['otpCode'] as String?,
);

Map<String, dynamic> _$VerifyOtpRequestBodyToJson(
  VerifyOtpRequestBody instance,
) => <String, dynamic>{
  'phoneNumber': instance.phoneNumber,
  'otpCode': instance.otpCode,
};

ResendOtpModel _$ResendOtpModelFromJson(Map<String, dynamic> json) =>
    ResendOtpModel(type: json['type'] as String?);

Map<String, dynamic> _$ResendOtpModelToJson(ResendOtpModel instance) =>
    <String, dynamic>{'type': instance.type};
