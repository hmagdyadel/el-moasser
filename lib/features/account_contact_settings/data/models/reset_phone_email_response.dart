import 'package:json_annotation/json_annotation.dart';

part 'reset_phone_email_response.g.dart';

@JsonSerializable()
class ResetPhoneEmailResponse {
  String? maskedIdentifier;
  int? expiresInSeconds;
  int? resendAvailableInSeconds;

  ResetPhoneEmailResponse({
    this.maskedIdentifier,
    this.expiresInSeconds,
    this.resendAvailableInSeconds,
  });

  factory ResetPhoneEmailResponse.fromJson(Map<String, dynamic> json) =>
      _$ResetPhoneEmailResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ResetPhoneEmailResponseToJson(this);
}
