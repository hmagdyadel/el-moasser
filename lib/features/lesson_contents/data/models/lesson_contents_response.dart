//import 'dart:convert';

import 'dart:convert';

import 'package:json_annotation/json_annotation.dart';

part 'lesson_contents_response.g.dart';

@JsonSerializable()
class LearningObjectModel {
  final String? id;
  final String? name;
  final String? referenceId;
  final String? lang;
  final String? mediaFile;
  final int? orientation;
  final int? maxDegree;
  final int? rewardPoints;
  final int? duration;
  final LosType? type;
  final LosType? subType;
  final int? accessLevel;
  final bool? isBranching;

  final String? status;
  final bool? isBookmarked;
  final int? userDegree;
  final int? lastPositionSeconds;

  final String? shareLink;
  @JsonKey(fromJson: _localizedStringFromJson)
   final String? typeName;
   final String? streamingUrl;
   final String? audioStreamUrl;

  // ── fields added from LastActivitiesResponse ──────────────────────────────
  final String? typeIcon;
  final String? formattedLastAccessedAt;
  final String? timeAgo;
  final String? subjectName;
  final String? description;
  final String? subjectSecondColorCode;
  final bool? isComplete;
  final LastActivityGrade? grade;
  final List<ChaptersModel>?chapters;

  //for los library
  final String? subjectColorCode;
  final String? thumbnail;
  final String? nodeName;


  LearningObjectModel({
    this.maxDegree,

    this.name,
    this.subjectColorCode,
    this.thumbnail,
    this.nodeName,
    this.lang,
    this.isBranching,
    this.referenceId,
    this.description,
    this.isBookmarked,
    this.chapters,

    this.userDegree,
    this.accessLevel,
    this.audioStreamUrl,
    this.streamingUrl,
    this.status,
    this.id,
    this.duration,
    this.mediaFile,
    this.orientation,
    this.rewardPoints,
    this.subType,

    this.type,
    this.shareLink,

    // added

    this.typeIcon,

    this.formattedLastAccessedAt,
    this.timeAgo,

    this.subjectName,

    this.subjectSecondColorCode,
    this.isComplete,
    this.grade,
    this.typeName,
    // this.subjectColorCode,
    //this.thumbnail,
    // this.subTypeName,
    // this.subjectId,
    this.lastPositionSeconds,
    // this.lastAccessedAt,
    //this.pageNumber,
    //this.arrange,
    // this.minDegree,
    // this.isComplete,
  });

  factory LearningObjectModel.fromJson(Map<String, dynamic> json) =>
      _$LearningObjectModelFromJson(json);

  Map<String, dynamic> toJson() => _$LearningObjectModelToJson(this);
  LearningObjectModel copyWith({
    String? id,
    String? name,
    String? referenceId,
    String? lang,
    String? mediaFile,
    int? orientation,
    int? maxDegree,
    int? rewardPoints,
    int? duration,
    LosType? type,
    LosType? subType,
    int? accessLevel,
    bool? isBranching,
    String? status,
    bool? isBookmarked,
    int? userDegree,
    int? lastPositionSeconds,
    String? shareLink,
    String? typeName,
    String? streamingUrl,
    String? audioStreamUrl,
    String? typeIcon,
    String? formattedLastAccessedAt,
    String? timeAgo,
    String? subjectName,
    String? description,
    String? subjectSecondColorCode,
    bool? isComplete,
    LastActivityGrade? grade,
    List<ChaptersModel>? chapters,
    String? subjectColorCode,
    String? thumbnail,
    String? nodeName,
  }) {
    return LearningObjectModel(
      id: id ?? this.id,
      name: name ?? this.name,
      referenceId: referenceId ?? this.referenceId,
      lang: lang ?? this.lang,
      mediaFile: mediaFile ?? this.mediaFile,
      orientation: orientation ?? this.orientation,
      maxDegree: maxDegree ?? this.maxDegree,
      rewardPoints: rewardPoints ?? this.rewardPoints,
      duration: duration ?? this.duration,
      type: type ?? this.type,
      subType: subType ?? this.subType,
      accessLevel: accessLevel ?? this.accessLevel,
      isBranching: isBranching ?? this.isBranching,
      status: status ?? this.status,
      isBookmarked: isBookmarked ?? this.isBookmarked,
      userDegree: userDegree ?? this.userDegree,
      lastPositionSeconds:
      lastPositionSeconds ?? this.lastPositionSeconds,
      shareLink: shareLink ?? this.shareLink,
      typeName: typeName ?? this.typeName,
      streamingUrl: streamingUrl ?? this.streamingUrl,
      audioStreamUrl: audioStreamUrl ?? this.audioStreamUrl,
      typeIcon: typeIcon ?? this.typeIcon,
      formattedLastAccessedAt:
      formattedLastAccessedAt ?? this.formattedLastAccessedAt,
      timeAgo: timeAgo ?? this.timeAgo,
      subjectName: subjectName ?? this.subjectName,
      description: description ?? this.description,
      subjectSecondColorCode:
      subjectSecondColorCode ?? this.subjectSecondColorCode,
      isComplete: isComplete ?? this.isComplete,
      grade: grade ?? this.grade,
      chapters: chapters ?? this.chapters,
      subjectColorCode: subjectColorCode ?? this.subjectColorCode,
      thumbnail: thumbnail ?? this.thumbnail,
      nodeName: nodeName ?? this.nodeName,
    );
  }
}
String? _stringFromJson(dynamic value) => value?.toString();
@JsonSerializable()
class LosType {
  final String? id;
  final String? name;
  final String? icon;
  final String? loTypeId;
  @JsonKey(fromJson: _stringFromJson)
  final String? key;
  LosType({this.id, this.name, this.icon,this.loTypeId,this.key});

  factory LosType.fromJson(Map<String, dynamic> json) =>
      _$LosTypeFromJson(json);

  Map<String, dynamic> toJson() => _$LosTypeToJson(this);
}

@JsonSerializable()
class ChaptersModel {
  final String? id;
  final String? name;
  final int? startTime;
  final String? thumbnailUrl;

  ChaptersModel({this.id, this.name, this.thumbnailUrl,this.startTime,});

  factory ChaptersModel.fromJson(Map<String, dynamic> json) =>
      _$ChaptersModelFromJson(json);

  Map<String, dynamic> toJson() => _$ChaptersModelToJson(this);
}




@JsonSerializable()
class LastActivityGrade {
  final String? id;
  final String? name;

  const LastActivityGrade({this.id, this.name});

  factory LastActivityGrade.fromJson(Map<String, dynamic> json) =>
      _$LastActivityGradeFromJson(json);

  Map<String, dynamic> toJson() => _$LastActivityGradeToJson(this);
}


String? _localizedStringFromJson(dynamic value) {
  if (value == null) return null;
  if (value is Map) return value['en'] as String?;
  if (value is String) {
    try {
      final decoded = jsonDecode(value);
      if (decoded is Map) return decoded['en'] as String?;
    } catch (_) {}
    return value;
  }
  return null;
}
