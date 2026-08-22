import 'package:json_annotation/json_annotation.dart';

import '../ui/widgets/study_plan_chart.dart';

part 'progress_chart_response.g.dart';

@JsonSerializable()
class ProgressChartResponse {
  @JsonKey(name: 'value')
  final List<ProgressChartPeriod>? periods;

  ProgressChartResponse({this.periods});

  factory ProgressChartResponse.fromJson(Map<String, dynamic> json) =>
      _$ProgressChartResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ProgressChartResponseToJson(this);
}

@JsonSerializable()
class ProgressChartPeriod {
  final String? periodLabel;
  final String? periodStartDate;
  final String? periodEndDate;
  final int? sentActivitiesCount;
  final int? studentInteractionCount;
  final bool? isCurrentPeriod;

  ProgressChartPeriod({
    this.periodLabel,
    this.periodStartDate,
    this.periodEndDate,
    this.sentActivitiesCount,
    this.studentInteractionCount,
    this.isCurrentPeriod,
  });

  factory ProgressChartPeriod.fromJson(Map<String, dynamic> json) =>
      _$ProgressChartPeriodFromJson(json);

  Map<String, dynamic> toJson() => _$ProgressChartPeriodToJson(this);

  /// The date shown on the X-axis — end of the period formatted as dd/MM.
  String get xAxisLabel {
    if (periodEndDate == null) return '';
    try {
      final date = DateTime.parse(periodEndDate!);
      final day = date.day.toString().padLeft(2, '0');
      final month = date.month.toString().padLeft(2, '0');
      return '$day/$month';
    } catch (_) {
      return periodLabel ?? '';
    }
  }

  /// Converts this period into the chart model the widget expects.
  StudyPlanChartModel toChartModel() {
    return StudyPlanChartModel(
      date: periodEndDate != null
          ? DateTime.tryParse(periodEndDate!) ?? DateTime.now()
          : DateTime.now(),
      planValue: sentActivitiesCount?.toDouble(),
      progressValue: studentInteractionCount?.toDouble(),
      isCurrentPeriod: isCurrentPeriod ?? false,
      xAxisLabel: xAxisLabel,
    );
  }
}