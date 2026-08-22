import 'package:json_annotation/json_annotation.dart';

part 'subscribers_model.g.dart';
@JsonSerializable()
class SubscriberModel {
  final String? id;
  final String? identityUserId;
  final String? gradeId;
  final String? fullName;
  final String? profileImage;
  final String? gender;
  final int? subscriberPoints;
  final int? maxCoursePoints;
  final int? reactionRatio;

  SubscriberModel({
    this.id,
    this.identityUserId,
    this.gradeId,
    this.fullName,
    this.profileImage,
    this.gender,
    this.subscriberPoints,
    this.maxCoursePoints,
    this.reactionRatio,
  });

  factory SubscriberModel.fromJson(Map<String, dynamic> json) =>
      _$SubscriberModelFromJson(json);

  Map<String, dynamic> toJson() => _$SubscriberModelToJson(this);
}