import 'package:json_annotation/json_annotation.dart';

part 'verify_password_request.g.dart';

@JsonSerializable()
class VerifyPasswordRequest {
  final String password;

  const VerifyPasswordRequest({required this.password});

  factory VerifyPasswordRequest.fromJson(Map<String, dynamic> json) =>
      _$VerifyPasswordRequestFromJson(json);

  Map<String, dynamic> toJson() => _$VerifyPasswordRequestToJson(this);

}