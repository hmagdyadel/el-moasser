import 'package:json_annotation/json_annotation.dart';

part 'empty_response_model.g.dart';
@JsonSerializable()
class EmptyResponse {
  const EmptyResponse();
  factory EmptyResponse.fromJson(Map<String, dynamic> json) =>
      _$EmptyResponseFromJson(json);

  Map<String, dynamic> toJson() => _$EmptyResponseToJson(this);

}
