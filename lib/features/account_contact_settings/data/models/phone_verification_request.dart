import 'package:json_annotation/json_annotation.dart';

part 'phone_verification_request.g.dart';

@JsonSerializable()
class PhoneVerificationRequest {
  String? otpCode;

  PhoneVerificationRequest({this.otpCode});

  factory PhoneVerificationRequest.fromJson(Map<String, dynamic> json) =>
      _$PhoneVerificationRequestFromJson(json);

  Map<String, dynamic> toJson() => _$PhoneVerificationRequestToJson(this);
}