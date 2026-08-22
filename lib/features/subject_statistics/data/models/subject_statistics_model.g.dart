// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subject_statistics_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SubjectStatisticsModel _$SubjectStatisticsModelFromJson(
  Map<String, dynamic> json,
) => SubjectStatisticsModel(
  commitmentPercentage: (json['commitmentPercentage'] as num).toInt(),
  videos: ProgressGroup.fromJson(json['videos'] as Map<String, dynamic>),
  files: ProgressGroup.fromJson(json['files'] as Map<String, dynamic>),
  activities: ProgressGroup.fromJson(
    json['activities'] as Map<String, dynamic>,
  ),
  assessments: ProgressGroup.fromJson(
    json['assessments'] as Map<String, dynamic>,
  ),
  recentAssessments: (json['recentAssessments'] as List<dynamic>)
      .map((e) => RecentAssessment.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$SubjectStatisticsModelToJson(
  SubjectStatisticsModel instance,
) => <String, dynamic>{
  'commitmentPercentage': instance.commitmentPercentage,
  'videos': instance.videos,
  'files': instance.files,
  'activities': instance.activities,
  'assessments': instance.assessments,
  'recentAssessments': instance.recentAssessments,
};

ProgressGroup _$ProgressGroupFromJson(Map<String, dynamic> json) =>
    ProgressGroup(
      completed: (json['completed'] as num).toInt(),
      total: (json['total'] as num).toInt(),
    );

Map<String, dynamic> _$ProgressGroupToJson(ProgressGroup instance) =>
    <String, dynamic>{'completed': instance.completed, 'total': instance.total};

RecentAssessment _$RecentAssessmentFromJson(Map<String, dynamic> json) =>
    RecentAssessment(
      name: json['name'] as String,
      score: (json['score'] as num).toInt(),
      maxDegree: (json['maxDegree'] as num).toInt(),
      scorePercentage: (json['scorePercentage'] as num).toInt(),
      date: DateTime.parse(json['date'] as String),
    );

Map<String, dynamic> _$RecentAssessmentToJson(RecentAssessment instance) =>
    <String, dynamic>{
      'name': instance.name,
      'score': instance.score,
      'maxDegree': instance.maxDegree,
      'scorePercentage': instance.scorePercentage,
      'date': instance.date.toIso8601String(),
    };
