// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'general_analytics_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GeneralAnalyticsResponse _$GeneralAnalyticsResponseFromJson(
  Map<String, dynamic> json,
) => GeneralAnalyticsResponse(
  grade: json['grade'] == null
      ? null
      : GradeRef.fromJson(json['grade'] as Map<String, dynamic>),
  terms: json['terms'] as List<dynamic>?,
  subjects: (json['subjects'] as List<dynamic>?)
      ?.map((e) => AnalyticsSubject.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$GeneralAnalyticsResponseToJson(
  GeneralAnalyticsResponse instance,
) => <String, dynamic>{
  'grade': instance.grade,
  'terms': instance.terms,
  'subjects': instance.subjects,
};

AnalyticsSubject _$AnalyticsSubjectFromJson(Map<String, dynamic> json) =>
    AnalyticsSubject(
      id: json['id'] as String?,
      gradeId: json['gradeId'] as String?,
      name: json['name'] as String?,
      colorCode: json['colorCode'] as String?,
      secondColorCode: json['secondColorCode'] as String?,
      iconPath: json['iconPath'] as String?,
      info: json['info'] as String?,
      gradeName: json['gradeName'] as String?,
      totalLOs: (json['totalLOs'] as num?)?.toInt(),
      viewedLOs: (json['viewedLOs'] as num?)?.toInt(),
      minDegree: (json['minDegree'] as num?)?.toInt(),
      maxDegree: (json['maxDegree'] as num?)?.toInt(),
      accessLevel: (json['accessLevel'] as num?)?.toInt(),
      viewedPercentage: json['viewedPercentage'] as num?,
      gradePercentage: json['gradePercentage'] as num?,
      earnedDegree: json['earnedDegree'] as num?,
      userDegree: json['userDegree'] as num?,
      commitmentPercentage: json['commitmentPercentage'] as num?,
    );

Map<String, dynamic> _$AnalyticsSubjectToJson(AnalyticsSubject instance) =>
    <String, dynamic>{
      'id': instance.id,
      'gradeId': instance.gradeId,
      'name': instance.name,
      'colorCode': instance.colorCode,
      'secondColorCode': instance.secondColorCode,
      'iconPath': instance.iconPath,
      'info': instance.info,
      'gradeName': instance.gradeName,
      'totalLOs': instance.totalLOs,
      'viewedLOs': instance.viewedLOs,
      'minDegree': instance.minDegree,
      'maxDegree': instance.maxDegree,
      'accessLevel': instance.accessLevel,
      'viewedPercentage': instance.viewedPercentage,
      'gradePercentage': instance.gradePercentage,
      'earnedDegree': instance.earnedDegree,
      'userDegree': instance.userDegree,
      'commitmentPercentage': instance.commitmentPercentage,
    };

GradeRef _$GradeRefFromJson(Map<String, dynamic> json) =>
    GradeRef(id: json['id'] as String?, name: json['name'] as String?);

Map<String, dynamic> _$GradeRefToJson(GradeRef instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
};
