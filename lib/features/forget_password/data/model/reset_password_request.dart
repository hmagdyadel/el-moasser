import 'package:freezed_annotation/freezed_annotation.dart';

part 'reset_password_request.g.dart';

@JsonSerializable()
class ResetPasswordRequest {
  String? newPassword;
  String? resetToken;

  @JsonKey(name: "confirmPassword")
  String? confirmPassword;



  ResetPasswordRequest({this.newPassword, this.confirmPassword,this.resetToken});

  Map<String, dynamic> toJson() => _$ResetPasswordRequestToJson(this);

  factory ResetPasswordRequest.fromJson(Map<String, dynamic> json) =>
      _$ResetPasswordRequestFromJson(json);
}