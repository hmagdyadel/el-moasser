import 'package:freezed_annotation/freezed_annotation.dart';

part 'check_otp_response.g.dart';

@JsonSerializable()
class CheckOtpResponse {
  String? resetToken;

  CheckOtpResponse({this.resetToken,});

  Map<String, dynamic> toJson() => _$CheckOtpResponseToJson(this);

  factory CheckOtpResponse.fromJson(Map<String, dynamic> json) =>
      _$CheckOtpResponseFromJson(json);
}
