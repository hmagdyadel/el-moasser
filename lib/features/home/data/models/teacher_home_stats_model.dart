import 'package:json_annotation/json_annotation.dart';

part 'teacher_home_stats_model.g.dart';

@JsonSerializable()
class TeacherHomeStatsModel {
  final StatsSummaryModel? assignments;
  final StatsSummaryModel? quizzes;
  final List<WeeklyStatModel>? weeks;

  TeacherHomeStatsModel({
    this.assignments,
    this.quizzes,
    this.weeks,
  });

  factory TeacherHomeStatsModel.fromJson(Map<String, dynamic> json) =>
      _$TeacherHomeStatsModelFromJson(json);

  Map<String, dynamic> toJson() => _$TeacherHomeStatsModelToJson(this);
}

@JsonSerializable()
class StatsSummaryModel {
  final int? total;
  final int? thisWeekCount;
  final double? changePercent;

  StatsSummaryModel({
    this.total,
    this.thisWeekCount,
    this.changePercent,
  });

  factory StatsSummaryModel.fromJson(Map<String, dynamic> json) =>
      _$StatsSummaryModelFromJson(json);

  Map<String, dynamic> toJson() => _$StatsSummaryModelToJson(this);
}

@JsonSerializable()
class WeeklyStatModel {
  final String? weekStart;
  final String? weekEnd;
  final int? assignmentCount;
  final int? quizCount;

  WeeklyStatModel({
    this.weekStart,
    this.weekEnd,
    this.assignmentCount,
    this.quizCount,
  });

  factory WeeklyStatModel.fromJson(Map<String, dynamic> json) =>
      _$WeeklyStatModelFromJson(json);

  Map<String, dynamic> toJson() => _$WeeklyStatModelToJson(this);
}
