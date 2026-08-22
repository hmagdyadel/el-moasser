// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reset_phone_email_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResetPhoneEmailResponse _$ResetPhoneEmailResponseFromJson(
  Map<String, dynamic> json,
) => ResetPhoneEmailResponse(
  maskedIdentifier: json['maskedIdentifier'] as String?,
  expiresInSeconds: (json['expiresInSeconds'] as num?)?.toInt(),
  resendAvailableInSeconds: (json['resendAvailableInSeconds'] as num?)?.toInt(),
);

Map<String, dynamic> _$ResetPhoneEmailResponseToJson(
  ResetPhoneEmailResponse instance,
) => <String, dynamic>{
  'maskedIdentifier': instance.maskedIdentifier,
  'expiresInSeconds': instance.expiresInSeconds,
  'resendAvailableInSeconds': instance.resendAvailableInSeconds,
};
