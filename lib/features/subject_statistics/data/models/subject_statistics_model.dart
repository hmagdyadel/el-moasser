import 'package:json_annotation/json_annotation.dart';

part 'subject_statistics_model.g.dart';

@JsonSerializable()
class SubjectStatisticsModel {
  final int commitmentPercentage;
  final ProgressGroup videos;
  final ProgressGroup files;
  final ProgressGroup activities;
  final ProgressGroup assessments;
  final List<RecentAssessment> recentAssessments;

  SubjectStatisticsModel({
    required this.commitmentPercentage,
    required this.videos,
    required this.files,
    required this.activities,
    required this.assessments,
    required this.recentAssessments,
  });

  factory SubjectStatisticsModel.fromJson(Map<String, dynamic> json) =>
      _$SubjectStatisticsModelFromJson(json);

  Map<String, dynamic> toJson() => _$SubjectStatisticsModelToJson(this);
}

@JsonSerializable()
class ProgressGroup {
  final int completed;
  final int total;

  ProgressGroup({required this.completed, required this.total});

  factory ProgressGroup.fromJson(Map<String, dynamic> json) =>
      _$ProgressGroupFromJson(json);

  Map<String, dynamic> toJson() => _$ProgressGroupToJson(this);
}

@JsonSerializable()
class RecentAssessment {
  final String name;
  final int score;
  final int maxDegree;
  final int scorePercentage;
  final DateTime date;

  RecentAssessment({
    required this.name,
    required this.score,
    required this.maxDegree,
    required this.scorePercentage,
    required this.date,
  });

  factory RecentAssessment.fromJson(Map<String, dynamic> json) =>
      _$RecentAssessmentFromJson(json);

  Map<String, dynamic> toJson() => _$RecentAssessmentToJson(this);
}
