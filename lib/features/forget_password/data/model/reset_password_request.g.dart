// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reset_password_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResetPasswordRequest _$ResetPasswordRequestFromJson(
  Map<String, dynamic> json,
) => ResetPasswordRequest(
  newPassword: json['newPassword'] as String?,
  confirmPassword: json['confirmPassword'] as String?,
  resetToken: json['resetToken'] as String?,
);

Map<String, dynamic> _$ResetPasswordRequestToJson(
  ResetPasswordRequest instance,
) => <String, dynamic>{
  'newPassword': instance.newPassword,
  'resetToken': instance.resetToken,
  'confirmPassword': instance.confirmPassword,
};
