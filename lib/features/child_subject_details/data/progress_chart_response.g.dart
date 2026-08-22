// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'progress_chart_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProgressChartResponse _$ProgressChartResponseFromJson(
  Map<String, dynamic> json,
) => ProgressChartResponse(
  periods: (json['value'] as List<dynamic>?)
      ?.map((e) => ProgressChartPeriod.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$ProgressChartResponseToJson(
  ProgressChartResponse instance,
) => <String, dynamic>{'value': instance.periods};

ProgressChartPeriod _$ProgressChartPeriodFromJson(Map<String, dynamic> json) =>
    ProgressChartPeriod(
      periodLabel: json['periodLabel'] as String?,
      periodStartDate: json['periodStartDate'] as String?,
      periodEndDate: json['periodEndDate'] as String?,
      sentActivitiesCount: (json['sentActivitiesCount'] as num?)?.toInt(),
      studentInteractionCount: (json['studentInteractionCount'] as num?)
          ?.toInt(),
      isCurrentPeriod: json['isCurrentPeriod'] as bool?,
    );

Map<String, dynamic> _$ProgressChartPeriodToJson(
  ProgressChartPeriod instance,
) => <String, dynamic>{
  'periodLabel': instance.periodLabel,
  'periodStartDate': instance.periodStartDate,
  'periodEndDate': instance.periodEndDate,
  'sentActivitiesCount': instance.sentActivitiesCount,
  'studentInteractionCount': instance.studentInteractionCount,
  'isCurrentPeriod': instance.isCurrentPeriod,
};
