// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'weekly_stats_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WeeklyStatsModel _$WeeklyStatsModelFromJson(Map<String, dynamic> json) =>
    WeeklyStatsModel(
      studentId: json['studentId'] as String?,
      studentName: json['studentName'] as String?,
      profileImage: json['profileImage'] as String?,
      gradeName: json['gradeName'] as String?,
      courseName: json['courseName'] as String?,
      overallScorePercent: json['overallScorePercent'] as num?,
      overallInteractionPercent: json['overallInteractionPercent'] as num?,
      degreesChart: (json['degreesChart'] as List<dynamic>?)
          ?.map((e) => DegreesChartModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      interactionChart: (json['interactionChart'] as List<dynamic>?)
          ?.map(
            (e) => InteractionChartModel.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
    );

Map<String, dynamic> _$WeeklyStatsModelToJson(WeeklyStatsModel instance) =>
    <String, dynamic>{
      'studentId': instance.studentId,
      'studentName': instance.studentName,
      'profileImage': instance.profileImage,
      'gradeName': instance.gradeName,
      'courseName': instance.courseName,
      'overallScorePercent': instance.overallScorePercent,
      'overallInteractionPercent': instance.overallInteractionPercent,
      'degreesChart': instance.degreesChart,
      'interactionChart': instance.interactionChart,
    };

DegreesChartModel _$DegreesChartModelFromJson(Map<String, dynamic> json) =>
    DegreesChartModel(
      weekStart: json['weekStart'] as String?,
      weekEnd: json['weekEnd'] as String?,
      sentMaxScore: json['sentMaxScore'] as num?,
      studentScore: json['studentScore'] as num?,
      scorePercent: json['scorePercent'] as num?,
    );

Map<String, dynamic> _$DegreesChartModelToJson(DegreesChartModel instance) =>
    <String, dynamic>{
      'weekStart': instance.weekStart,
      'weekEnd': instance.weekEnd,
      'sentMaxScore': instance.sentMaxScore,
      'studentScore': instance.studentScore,
      'scorePercent': instance.scorePercent,
    };

InteractionChartModel _$InteractionChartModelFromJson(
  Map<String, dynamic> json,
) => InteractionChartModel(
  weekStart: json['weekStart'] as String?,
  weekEnd: json['weekEnd'] as String?,
  sentCount: json['sentCount'] as num?,
  interactionCount: json['interactionCount'] as num?,
);

Map<String, dynamic> _$InteractionChartModelToJson(
  InteractionChartModel instance,
) => <String, dynamic>{
  'weekStart': instance.weekStart,
  'weekEnd': instance.weekEnd,
  'sentCount': instance.sentCount,
  'interactionCount': instance.interactionCount,
};
