// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lesson_contents_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LearningObjectModel _$LearningObjectModelFromJson(Map<String, dynamic> json) =>
    LearningObjectModel(
      maxDegree: (json['maxDegree'] as num?)?.toInt(),
      name: json['name'] as String?,
      subjectColorCode: json['subjectColorCode'] as String?,
      thumbnail: json['thumbnail'] as String?,
      nodeName: json['nodeName'] as String?,
      lang: json['lang'] as String?,
      isBranching: json['isBranching'] as bool?,
      referenceId: json['referenceId'] as String?,
      description: json['description'] as String?,
      isBookmarked: json['isBookmarked'] as bool?,
      chapters: (json['chapters'] as List<dynamic>?)
          ?.map((e) => ChaptersModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      userDegree: (json['userDegree'] as num?)?.toInt(),
      accessLevel: (json['accessLevel'] as num?)?.toInt(),
      audioStreamUrl: json['audioStreamUrl'] as String?,
      streamingUrl: json['streamingUrl'] as String?,
      status: json['status'] as String?,
      id: json['id'] as String?,
      duration: (json['duration'] as num?)?.toInt(),
      mediaFile: json['mediaFile'] as String?,
      orientation: (json['orientation'] as num?)?.toInt(),
      rewardPoints: (json['rewardPoints'] as num?)?.toInt(),
      subType: json['subType'] == null
          ? null
          : LosType.fromJson(json['subType'] as Map<String, dynamic>),
      type: json['type'] == null
          ? null
          : LosType.fromJson(json['type'] as Map<String, dynamic>),
      shareLink: json['shareLink'] as String?,
      typeIcon: json['typeIcon'] as String?,
      formattedLastAccessedAt: json['formattedLastAccessedAt'] as String?,
      timeAgo: json['timeAgo'] as String?,
      subjectName: json['subjectName'] as String?,
      subjectSecondColorCode: json['subjectSecondColorCode'] as String?,
      isComplete: json['isComplete'] as bool?,
      grade: json['grade'] == null
          ? null
          : LastActivityGrade.fromJson(json['grade'] as Map<String, dynamic>),
      typeName: _localizedStringFromJson(json['typeName']),
      lastPositionSeconds: (json['lastPositionSeconds'] as num?)?.toInt(),
    );

Map<String, dynamic> _$LearningObjectModelToJson(
  LearningObjectModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'referenceId': instance.referenceId,
  'lang': instance.lang,
  'mediaFile': instance.mediaFile,
  'orientation': instance.orientation,
  'maxDegree': instance.maxDegree,
  'rewardPoints': instance.rewardPoints,
  'duration': instance.duration,
  'type': instance.type,
  'subType': instance.subType,
  'accessLevel': instance.accessLevel,
  'isBranching': instance.isBranching,
  'status': instance.status,
  'isBookmarked': instance.isBookmarked,
  'userDegree': instance.userDegree,
  'lastPositionSeconds': instance.lastPositionSeconds,
  'shareLink': instance.shareLink,
  'typeName': instance.typeName,
  'streamingUrl': instance.streamingUrl,
  'audioStreamUrl': instance.audioStreamUrl,
  'typeIcon': instance.typeIcon,
  'formattedLastAccessedAt': instance.formattedLastAccessedAt,
  'timeAgo': instance.timeAgo,
  'subjectName': instance.subjectName,
  'description': instance.description,
  'subjectSecondColorCode': instance.subjectSecondColorCode,
  'isComplete': instance.isComplete,
  'grade': instance.grade,
  'chapters': instance.chapters,
  'subjectColorCode': instance.subjectColorCode,
  'thumbnail': instance.thumbnail,
  'nodeName': instance.nodeName,
};

LosType _$LosTypeFromJson(Map<String, dynamic> json) => LosType(
  id: json['id'] as String?,
  name: json['name'] as String?,
  icon: json['icon'] as String?,
  loTypeId: json['loTypeId'] as String?,
  key: _stringFromJson(json['key']),
);

Map<String, dynamic> _$LosTypeToJson(LosType instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'icon': instance.icon,
  'loTypeId': instance.loTypeId,
  'key': instance.key,
};

ChaptersModel _$ChaptersModelFromJson(Map<String, dynamic> json) =>
    ChaptersModel(
      id: json['id'] as String?,
      name: json['name'] as String?,
      thumbnailUrl: json['thumbnailUrl'] as String?,
      startTime: (json['startTime'] as num?)?.toInt(),
    );

Map<String, dynamic> _$ChaptersModelToJson(ChaptersModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'startTime': instance.startTime,
      'thumbnailUrl': instance.thumbnailUrl,
    };

LastActivityGrade _$LastActivityGradeFromJson(Map<String, dynamic> json) =>
    LastActivityGrade(id: json['id'] as String?, name: json['name'] as String?);

Map<String, dynamic> _$LastActivityGradeToJson(LastActivityGrade instance) =>
    <String, dynamic>{'id': instance.id, 'name': instance.name};
