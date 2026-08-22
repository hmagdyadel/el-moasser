import 'package:json_annotation/json_annotation.dart';
part 'send_otp_request.g.dart';
@JsonSerializable()
class SendOtpRequest {
  String? identifier;

  @JsonKey(name: "identifierType")
  String? identifierType;

  SendOtpRequest({this.identifier, this.identifierType,});

  factory SendOtpRequest.fromJson(Map<String, dynamic> json)  =>_$SendOtpRequestFromJson(json);

  Map<String, dynamic> toJson()  =>_$SendOtpRequestToJson(this);
}
