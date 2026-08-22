// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'teacher_home_stats_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TeacherHomeStatsModel _$TeacherHomeStatsModelFromJson(
  Map<String, dynamic> json,
) => TeacherHomeStatsModel(
  assignments: json['assignments'] == null
      ? null
      : StatsSummaryModel.fromJson(json['assignments'] as Map<String, dynamic>),
  quizzes: json['quizzes'] == null
      ? null
      : StatsSummaryModel.fromJson(json['quizzes'] as Map<String, dynamic>),
  weeks: (json['weeks'] as List<dynamic>?)
      ?.map((e) => WeeklyStatModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$TeacherHomeStatsModelToJson(
  TeacherHomeStatsModel instance,
) => <String, dynamic>{
  'assignments': instance.assignments,
  'quizzes': instance.quizzes,
  'weeks': instance.weeks,
};

StatsSummaryModel _$StatsSummaryModelFromJson(Map<String, dynamic> json) =>
    StatsSummaryModel(
      total: (json['total'] as num?)?.toInt(),
      thisWeekCount: (json['thisWeekCount'] as num?)?.toInt(),
      changePercent: (json['changePercent'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$StatsSummaryModelToJson(StatsSummaryModel instance) =>
    <String, dynamic>{
      'total': instance.total,
      'thisWeekCount': instance.thisWeekCount,
      'changePercent': instance.changePercent,
    };

WeeklyStatModel _$WeeklyStatModelFromJson(Map<String, dynamic> json) =>
    WeeklyStatModel(
      weekStart: json['weekStart'] as String?,
      weekEnd: json['weekEnd'] as String?,
      assignmentCount: (json['assignmentCount'] as num?)?.toInt(),
      quizCount: (json['quizCount'] as num?)?.toInt(),
    );

Map<String, dynamic> _$WeeklyStatModelToJson(WeeklyStatModel instance) =>
    <String, dynamic>{
      'weekStart': instance.weekStart,
      'weekEnd': instance.weekEnd,
      'assignmentCount': instance.assignmentCount,
      'quizCount': instance.quizCount,
    };
