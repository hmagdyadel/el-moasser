import 'package:json_annotation/json_annotation.dart';

part 'weekly_stats_model.g.dart';

@JsonSerializable()
class WeeklyStatsModel {
  final String? studentId;
  final String? studentName;
  final String? profileImage;
  final String? gradeName;
  final String? courseName;
  final num? overallScorePercent;
  final num? overallInteractionPercent;
  final List<DegreesChartModel>? degreesChart;
  final List<InteractionChartModel>? interactionChart;

  WeeklyStatsModel({
    this.studentId,
    this.studentName,
    this.profileImage,
    this.gradeName,
    this.courseName,
    this.overallScorePercent,
    this.overallInteractionPercent,
    this.degreesChart,
    this.interactionChart,
  });

  factory WeeklyStatsModel.fromJson(Map<String, dynamic> json) => _$WeeklyStatsModelFromJson(json);
  Map<String, dynamic> toJson() => _$WeeklyStatsModelToJson(this);
}

@JsonSerializable()
class DegreesChartModel {
  final String? weekStart;
  final String? weekEnd;
  final num? sentMaxScore;
  final num? studentScore;
  final num? scorePercent;

  DegreesChartModel({
    this.weekStart,
    this.weekEnd,
    this.sentMaxScore,
    this.studentScore,
    this.scorePercent,
  });

  factory DegreesChartModel.fromJson(Map<String, dynamic> json) => _$DegreesChartModelFromJson(json);
  Map<String, dynamic> toJson() => _$DegreesChartModelToJson(this);
}

@JsonSerializable()
class InteractionChartModel {
  final String? weekStart;
  final String? weekEnd;
  final num? sentCount;
  final num? interactionCount;

  InteractionChartModel({
    this.weekStart,
    this.weekEnd,
    this.sentCount,
    this.interactionCount,
  });

  factory InteractionChartModel.fromJson(Map<String, dynamic> json) => _$InteractionChartModelFromJson(json);
  Map<String, dynamic> toJson() => _$InteractionChartModelToJson(this);
}
