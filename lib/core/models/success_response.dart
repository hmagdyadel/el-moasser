import 'package:json_annotation/json_annotation.dart';
part 'success_response.g.dart';

@JsonSerializable()
class SuccessResponse {
  bool? status;
  String? message;

  SuccessResponse({this.status, this.message});

  factory SuccessResponse.fromJson(Map<String, dynamic> json) =>_$SuccessResponseFromJson(json);

  Map<String, dynamic> toJson() => _$SuccessResponseToJson(this);
}