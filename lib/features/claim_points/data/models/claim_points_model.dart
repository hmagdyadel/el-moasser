import 'dart:convert';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'claim_points_model.g.dart';

@JsonSerializable(includeIfNull: false)
class ClaimPointsModel {

  String? sourceId;
  bool? isLO;
  // details is a JSON-encoded string: {"watchedDuration": x, "videoDuration": y}
  String? details;

  ClaimPointsModel({
    required this.sourceId,
    required this.isLO,
    required int watchedDuration,
    required int videoDuration,
  }) : details = jsonEncode({
          'watchedDuration': watchedDuration,
          'videoDuration': videoDuration,
        });

  Map<String, dynamic> toJson() => _$ClaimPointsModelToJson(this);

  factory ClaimPointsModel.fromJson(Map<String, dynamic> json) =>
      _$ClaimPointsModelFromJson(json);
}
