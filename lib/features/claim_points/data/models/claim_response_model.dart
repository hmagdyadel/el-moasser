import 'package:freezed_annotation/freezed_annotation.dart';

part 'claim_response_model.g.dart';

@JsonSerializable(includeIfNull: false)
class ClaimResponseModel {

  int? pointsAwarded;
  int? totalPoints;

  ClaimResponseModel({required this.pointsAwarded,this.totalPoints});

  Map<String, dynamic> toJson() => _$ClaimResponseModelToJson(this);

  factory ClaimResponseModel.fromJson(Map<String, dynamic> json) =>
      _$ClaimResponseModelFromJson(json);
}
