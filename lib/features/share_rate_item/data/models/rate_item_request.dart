import 'package:freezed_annotation/freezed_annotation.dart';

part 'rate_item_request.g.dart';

@JsonSerializable(includeIfNull: false)
class RateItemRequest {
  String rating;
  String? comment;

  RateItemRequest({required this.rating, required this.comment});

  Map<String, dynamic> toJson() => _$RateItemRequestToJson(this);

  factory RateItemRequest.fromJson(Map<String, dynamic> json) =>
      _$RateItemRequestFromJson(json);
}
