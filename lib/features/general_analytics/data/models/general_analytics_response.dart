import 'package:json_annotation/json_annotation.dart';

part 'general_analytics_response.g.dart';

@JsonSerializable()
class GeneralAnalyticsResponse {
  final GradeRef? grade;
  final List<dynamic>? terms;
  final List<AnalyticsSubject>? subjects;

  const GeneralAnalyticsResponse({this.grade, this.terms, this.subjects});

  factory GeneralAnalyticsResponse.fromJson(Map<String, dynamic> json) =>
      _$GeneralAnalyticsResponseFromJson(json);

  Map<String, dynamic> toJson() => _$GeneralAnalyticsResponseToJson(this);
}

// ── Subject ───────────────────────────────────────────────────────────────────

@JsonSerializable()
class AnalyticsSubject {
  final String? id;
  final String? gradeId;
  final String? name;
  final String? colorCode;
  final String? secondColorCode;
  final String? iconPath;
  final String? info;
  final String? gradeName;
  final int? totalLOs;
  final int? viewedLOs;
  final int? minDegree;
  final int? maxDegree;
  final int? accessLevel;
  final num? viewedPercentage;
  final num? gradePercentage;
  final num? earnedDegree;
  final num? userDegree;
  final num? commitmentPercentage;


  const AnalyticsSubject({
    this.id,
    this.gradeId,
    this.name,
    this.colorCode,
    this.secondColorCode,
    this.iconPath,
    this.info,
    this.gradeName,
    this.totalLOs,
    this.viewedLOs,
    this.minDegree,
    this.maxDegree,
    this.accessLevel,
    this.viewedPercentage,
    this.gradePercentage,
    this.earnedDegree,
    this.userDegree,
    this.commitmentPercentage,

  });

  factory AnalyticsSubject.fromJson(Map<String, dynamic> json) =>
      _$AnalyticsSubjectFromJson(json);

  Map<String, dynamic> toJson() => _$AnalyticsSubjectToJson(this);
}

// ── Grade Ref ─────────────────────────────────────────────────────────────────


@JsonSerializable()
class GradeRef {
  final String? id;
  final String? name;

  const GradeRef({this.id, this.name});

  factory GradeRef.fromJson(Map<String, dynamic> json) =>
      _$GradeRefFromJson(json);

  Map<String, dynamic> toJson() => _$GradeRefToJson(this);
}
