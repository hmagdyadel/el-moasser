import 'package:json_annotation/json_annotation.dart';

part 'send_otp_response.g.dart';

@JsonSerializable()
class SendOtpResponse {
 // bool? status;
  String? maskedIdentifier;
 // SendOtpDataModel? data;

  SendOtpResponse({this.maskedIdentifier,});

  factory SendOtpResponse.fromJson(Map<String, dynamic> json) =>
      _$SendOtpResponseFromJson(json);

  Map<String, dynamic> toJson() => _$SendOtpResponseToJson(this);
}

// @JsonSerializable()
// class SendOtpDataModel {
//   @JsonKey(name: "reset_token")
//   String? resetToken;
//
//   @JsonKey(name: "expire_in")
//   int? expireIn;
//
//   SendOtpDataModel({this.resetToken, this.expireIn});
//
//   factory SendOtpDataModel.fromJson(Map<String, dynamic> json) =>
//       _$SendOtpDataModelFromJson(json);
//
//   Map<String, dynamic> toJson() => _$SendOtpDataModelToJson(this);
// }
