// import 'package:json_annotation/json_annotation.dart';
//
// part 'verify_otp_response.g.dart';
//
// @JsonSerializable()
// class VerifyOTPResponse {
//   bool? status;
//   String? message;
//   // @JsonKey(name: "user_token")
//   // String? userToken;
//   Map<String, List<String>>? errors; // Add errors field as a Map<String, List<String>>
//
//   VerifyOTPResponse({this.status, this.message, this.errors});
//
//   factory VerifyOTPResponse.fromJson(Map<String, dynamic> json) =>
//       _$VerifyOTPResponseFromJson(json);
//   Map<String, dynamic> toJson() => _$VerifyOTPResponseToJson(this);
// }