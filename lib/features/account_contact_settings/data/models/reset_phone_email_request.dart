import 'package:json_annotation/json_annotation.dart';

part 'reset_phone_email_request.g.dart';

@JsonSerializable()
class ResetPhoneEmailRequest {
  String? newEmail;
  String? newPhone;
  String? currentPassword;

  ResetPhoneEmailRequest({
    this.currentPassword,
    this.newPhone,
    this.newEmail,
  });

  factory ResetPhoneEmailRequest.fromJson(Map<String, dynamic> json) =>
      _$ResetPhoneEmailRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ResetPhoneEmailRequestToJson(this);
}

@JsonSerializable()
class VerifyPhoneEmailRequest {
  String? newValue;
  String? otpCode;

  VerifyPhoneEmailRequest({this.newValue, this.otpCode});

  factory VerifyPhoneEmailRequest.fromJson(Map<String, dynamic> json) =>
      _$VerifyPhoneEmailRequestFromJson(json);

  Map<String, dynamic> toJson() => _$VerifyPhoneEmailRequestToJson(this);
}
