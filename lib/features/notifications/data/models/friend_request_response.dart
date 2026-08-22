import 'package:json_annotation/json_annotation.dart';

part 'friend_request_response.g.dart';

@JsonSerializable()
class FriendRequestResponseModel {
  final bool isAccepted; // "accept" or "reject"

  const FriendRequestResponseModel({required this.isAccepted});

  factory FriendRequestResponseModel.fromJson(Map<String, dynamic> json) =>
      _$FriendRequestResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$FriendRequestResponseModelToJson(this);

}