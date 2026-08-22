import 'package:json_annotation/json_annotation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:el_moasser_app/features/lesson_contents/data/models/lesson_contents_response.dart';

part 'learning_object_model.g.dart';

@JsonSerializable()
class LOSLibraryResponse {
  @JsonKey(name: 'items')
  final List<LearningObjectModel>? learningObjectList;
  final int? totalCount;
  @JsonKey(name: 'types')
  final List<LosType>? learningObjectTypes;

  LOSLibraryResponse({this.learningObjectList, this.totalCount, this.learningObjectTypes});

factory LOSLibraryResponse.fromJson(Map<String, dynamic> json) {
    if (json.containsKey('value') && json['value'] != null && json['value'] is Map) {
      return _$LOSLibraryResponseFromJson(json['value'] as Map<String, dynamic>);
    }
    return _$LOSLibraryResponseFromJson(json);
  }
}


/*
String? _stringFromJson(dynamic value) => value?.toString();
String? _stringFromJson(dynamic value) => value?.toString();
String? _stringFromJson(dynamic value) => value?.toString();
@JsonSerializable()
class LearningObjectType {
  final String? id;
  final String? name;
  final String? icon;
  @JsonKey(fromJson: _stringFromJson)
  final String? key;

  LearningObjectType({
    this.id,
    this.name,
    this.icon,
    this.key,
  });

  factory LearningObjectType.fromJson(Map<String, dynamic> json) =>
      _$LearningObjectTypeFromJson(json);
}
@JsonSerializable()
class LearningObjectsResponse {
  final LearningObjectsValue? value;
  final int? totalCount;
  @JsonKey(name: 'types')
  final List<LearningObjectType>? learningObjectTypes;

  LearningObjectsResponse({this.value, this.totalCount, this.learningObjectTypes});

  factory LearningObjectsResponse.fromJson(Map<String, dynamic> json) =>
      _$LearningObjectsResponseFromJson(json);
}

@JsonSerializable()
class LearningObjectsValue {
  final List<LearningObject>? items;
  final int? totalCount;
  @JsonKey(name: 'types')
  final List<LearningObjectType>? learningObjectTypes;

  LearningObjectsValue({this.items, this.totalCount, this.learningObjectTypes});

  factory LearningObjectsValue.fromJson(Map<String, dynamic> json) =>
      _$LearningObjectsValueFromJson(json);
}

@JsonSerializable()
class LearningObject {
  final String? id;
  final String? name;
  final String? subjectName;
  final String? subjectIcon;
  final String? subjectColorCode;
  final String? subjectSecondColorCode;
  final String? nodeName;
  final String? gradeId;
  @StringToNameConverter()
  final Name? termName;
  final String? trackId;
  final String? trackName;
  final String? thumbnail;
  final String? mediaFile;
  final String? keywords;
  final int? orientation;
  final num? minDegree;
  final num? maxDegree;
  final num? rewardPoints;
  final num? duration;
  final String? info;
  final String? facts;
  final bool? active;
  final String? referenceId;
  final String? description;
  final bool? isBranching;
  final String? updatedTime;
  final LearningObjectType? type;
  final int? accessLevel;
  final int? arrange;
  final bool? isComplete;
  final String? status;
  final bool? isBookmarked;
  final num? userDegree;
  final String? subjectId;
  final String? nodeId;
  final String? shareLink;
  final String? streamingUrl;
  final String? audioStreamUrl;
  final VideoMetadata? videoMetadata;
  final List<Chapter>? chapters;
  final int? numberOfQuestions;
  final int? deductionPoints;
  final int? freeAttempts;

  LearningObject({
    this.id,
    this.name,
    this.subjectName,
    this.subjectIcon,
    this.subjectColorCode,
    this.subjectSecondColorCode,
    this.nodeName,
    this.gradeId,
    this.termName,
    this.trackId,
    this.trackName,
    this.thumbnail,
    this.mediaFile,
    this.keywords,
    this.orientation,
    this.minDegree,
    this.maxDegree,
    this.rewardPoints,
    this.duration,
    this.info,
    this.facts,
    this.active,
    this.referenceId,
    this.description,
    this.isBranching,
    this.updatedTime,
    this.type,
    this.accessLevel,
    this.arrange,
    this.isComplete,
    this.status,
    this.isBookmarked,
    this.userDegree,
    this.subjectId,
    this.nodeId,
    this.shareLink,
    this.streamingUrl,
    this.audioStreamUrl,
    this.videoMetadata,
    this.chapters,
    this.numberOfQuestions,
    this.deductionPoints,
    this.freeAttempts,
  });

  factory LearningObject.fromJson(Map<String, dynamic> json) =>
      _$LearningObjectFromJson(json);

  LearningObject copyWith({
    String? id,
    String? name,
    String? subjectName,
    String? subjectIcon,
    String? subjectColorCode,
    String? subjectSecondColorCode,
    String? nodeName,
    String? gradeId,
    Name? termName,
    String? trackId,
    String? trackName,
    String? thumbnail,
    String? mediaFile,
    String? keywords,
    int? orientation,
    num? minDegree,
    num? maxDegree,
    num? rewardPoints,
    num? duration,
    String? info,
    String? facts,
    bool? active,
    String? referenceId,
    String? description,
    bool? isBranching,
    String? updatedTime,
    LearningObjectType? type,
    int? accessLevel,
    int? arrange,
    bool? isComplete,
    String? status,
    bool? isBookmarked,
    num? userDegree,
    String? subjectId,
    String? nodeId,
    String? shareLink,
    String? streamingUrl,
    String? audioStreamUrl,
    VideoMetadata? videoMetadata,
    List<Chapter>? chapters,
    int? numberOfQuestions,
    int? deductionPoints,
    int? freeAttempts,
  }) {
    return LearningObject(
      id: id ?? this.id,
      name: name ?? this.name,
      subjectName: subjectName ?? this.subjectName,
      subjectIcon: subjectIcon ?? this.subjectIcon,
      subjectColorCode: subjectColorCode ?? this.subjectColorCode,
      subjectSecondColorCode: subjectSecondColorCode ?? this.subjectSecondColorCode,
      nodeName: nodeName ?? this.nodeName,
      gradeId: gradeId ?? this.gradeId,
      termName: termName ?? this.termName,
      trackId: trackId ?? this.trackId,
      trackName: trackName ?? this.trackName,
      thumbnail: thumbnail ?? this.thumbnail,
      mediaFile: mediaFile ?? this.mediaFile,
      keywords: keywords ?? this.keywords,
      orientation: orientation ?? this.orientation,
      minDegree: minDegree ?? this.minDegree,
      maxDegree: maxDegree ?? this.maxDegree,
      rewardPoints: rewardPoints ?? this.rewardPoints,
      duration: duration ?? this.duration,
      info: info ?? this.info,
      facts: facts ?? this.facts,
      active: active ?? this.active,
      referenceId: referenceId ?? this.referenceId,
      description: description ?? this.description,
      isBranching: isBranching ?? this.isBranching,
      updatedTime: updatedTime ?? this.updatedTime,
      type: type ?? this.type,
      accessLevel: accessLevel ?? this.accessLevel,
      arrange: arrange ?? this.arrange,
      isComplete: isComplete ?? this.isComplete,
      status: status ?? this.status,
      isBookmarked: isBookmarked ?? this.isBookmarked,
      userDegree: userDegree ?? this.userDegree,
      subjectId: subjectId ?? this.subjectId,
      nodeId: nodeId ?? this.nodeId,
      shareLink: shareLink ?? this.shareLink,
      streamingUrl: streamingUrl ?? this.streamingUrl,
      audioStreamUrl: audioStreamUrl ?? this.audioStreamUrl,
      videoMetadata: videoMetadata ?? this.videoMetadata,
      chapters: chapters ?? this.chapters,
      numberOfQuestions: numberOfQuestions ?? this.numberOfQuestions,
      deductionPoints: deductionPoints ?? this.deductionPoints,
      freeAttempts: freeAttempts ?? this.freeAttempts,
    );
  }
}

@JsonSerializable()
class LearningObjectType {
  final String? id;
  final String? name;
  final String? icon;
  @JsonKey(fromJson: _stringFromJson)
  final String? key;

  LearningObjectType({
    this.id,
    this.name,
    this.icon,
    this.key,
  });

  factory LearningObjectType.fromJson(Map<String, dynamic> json) =>
      _$LearningObjectTypeFromJson(json);
}

@JsonSerializable()
class VideoMetadata {
  final int? id;
  @JsonKey(name: 'content_video_id')
  final int? contentVideoId;
  final String? name;
  final String? time;
  final num? duration;
  final String? type;
  final String? status;
  @JsonKey(name: 'intro_id')
  final int? introId;
  @JsonKey(name: 'outro_id')
  final int? outroId;
  @JsonKey(name: 'watermark_type')
  final String? watermarkType;
  @JsonKey(name: 'watermark_path')
  final String? watermarkPath;
  @JsonKey(name: 'watermark_start')
  final num? watermarkStart;
  @JsonKey(name: 'watermark_end')
  final num? watermarkEnd;
  @JsonKey(name: 'streaming_url')
  final String? streamingUrl;
  @JsonKey(name: 'audio_stream_url')
  final String? audioStreamUrl;

  VideoMetadata({
    this.id,
    this.contentVideoId,
    this.name,
    this.time,
    this.duration,
    this.type,
    this.status,
    this.introId,
    this.outroId,
    this.watermarkType,
    this.watermarkPath,
    this.watermarkStart,
    this.watermarkEnd,
    this.streamingUrl,
    this.audioStreamUrl,
  });

  factory VideoMetadata.fromJson(Map<String, dynamic> json) =>
      _$VideoMetadataFromJson(json);
}

@JsonSerializable()
class Chapter {
  final String? id;
  final String? name;
  final num? startTime;
  final String? thumbnailUrl;

  Chapter({
    this.id,
    this.name,
    this.startTime,
    this.thumbnailUrl,
  });

  factory Chapter.fromJson(Map<String, dynamic> json) =>
      _$ChapterFromJson(json);
}

extension LearningObjectMapper on LearningObject {
  LearningObjectModel toLearningObjectModel() {
    return LearningObjectModel(
      id: id,
      name: name,
      description: description,
      isBookmarked: isBookmarked,
      userDegree: userDegree?.toInt(),
      status: status,
      audioStreamUrl: audioStreamUrl,
      streamingUrl: streamingUrl,
      maxDegree: maxDegree?.toInt(),
      duration: duration?.toInt(),
      mediaFile: mediaFile,
      referenceId: referenceId,
      orientation: orientation,
      rewardPoints: rewardPoints?.toInt(),
      type: type != null
          ? LosType(id: type!.id, name: type!.name, icon: type!.icon)
          : null,
      shareLink: shareLink,
      subjectName: subjectName,
      subjectSecondColorCode: subjectSecondColorCode,
      isComplete: isComplete,
      typeName: type?.name,

    );
  }
}
*/