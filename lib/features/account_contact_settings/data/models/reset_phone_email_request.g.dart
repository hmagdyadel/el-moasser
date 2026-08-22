// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reset_phone_email_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResetPhoneEmailRequest _$ResetPhoneEmailRequestFromJson(
  Map<String, dynamic> json,
) => ResetPhoneEmailRequest(
  currentPassword: json['currentPassword'] as String?,
  newPhone: json['newPhone'] as String?,
  newEmail: json['newEmail'] as String?,
);

Map<String, dynamic> _$ResetPhoneEmailRequestToJson(
  ResetPhoneEmailRequest instance,
) => <String, dynamic>{
  'newEmail': instance.newEmail,
  'newPhone': instance.newPhone,
  'currentPassword': instance.currentPassword,
};

VerifyPhoneEmailRequest _$VerifyPhoneEmailRequestFromJson(
  Map<String, dynamic> json,
) => VerifyPhoneEmailRequest(
  newValue: json['newValue'] as String?,
  otpCode: json['otpCode'] as String?,
);

Map<String, dynamic> _$VerifyPhoneEmailRequestToJson(
  VerifyPhoneEmailRequest instance,
) => <String, dynamic>{
  'newValue': instance.newValue,
  'otpCode': instance.otpCode,
};
