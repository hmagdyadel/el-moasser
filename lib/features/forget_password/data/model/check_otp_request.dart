import 'package:freezed_annotation/freezed_annotation.dart';

part 'check_otp_request.g.dart';

@JsonSerializable()
class CheckOtpRequest {

  String? identifier;
  String? otpCode;



  CheckOtpRequest({this.identifier,this.otpCode});

  Map<String, dynamic> toJson() => _$CheckOtpRequestToJson(this);

  factory CheckOtpRequest.fromJson(Map<String, dynamic> json) =>
      _$CheckOtpRequestFromJson(json);
}
