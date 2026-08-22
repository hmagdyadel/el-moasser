// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bookmarks_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BookmarksResponse _$BookmarksResponseFromJson(
  Map<String, dynamic> json,
) => BookmarksResponse(
  attachments: (json['attachments'] as List<dynamic>?)
      ?.map((e) => LearningObjectSubject.fromJson(e as Map<String, dynamic>))
      .toList(),
  dictionary: (json['dictionary'] as List<dynamic>?)
      ?.map((e) => LearningObjectSubject.fromJson(e as Map<String, dynamic>))
      .toList(),
  videos: (json['videos'] as List<dynamic>?)
      ?.map((e) => LearningObjectSubject.fromJson(e as Map<String, dynamic>))
      .toList(),
  interactiveElements: (json['interactiveElements'] as List<dynamic>?)
      ?.map((e) => LearningObjectSubject.fromJson(e as Map<String, dynamic>))
      .toList(),
  assessments: (json['assessments'] as List<dynamic>?)
      ?.map((e) => LearningObjectSubject.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$BookmarksResponseToJson(BookmarksResponse instance) =>
    <String, dynamic>{
      'attachments': instance.attachments,
      'dictionary': instance.dictionary,
      'videos': instance.videos,
      'interactiveElements': instance.interactiveElements,
      'assessments': instance.assessments,
    };

LearningObjectSubject _$LearningObjectSubjectFromJson(
  Map<String, dynamic> json,
) => LearningObjectSubject(
  subjectId: json['subjectId'] as String?,
  subjectName: json['subjectName'] as String?,
  languageCode: json['languageCode'] as String?,
  subjectIcon: json['subjectIcon'] as String?,
  termName: const StringToNameConverter().fromJson(json['termName']),
  items: (json['items'] as List<dynamic>?)
      ?.map((e) => LearningObjectItem.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$LearningObjectSubjectToJson(
  LearningObjectSubject instance,
) => <String, dynamic>{
  'subjectId': instance.subjectId,
  'subjectName': instance.subjectName,
  'subjectIcon': instance.subjectIcon,
  'languageCode': instance.languageCode,
  'termName': const StringToNameConverter().toJson(instance.termName),
  'items': instance.items,
};

LearningObjectItem _$LearningObjectItemFromJson(Map<String, dynamic> json) =>
    LearningObjectItem(
      id: json['id'] as String?,
      title: json['title'] as String?,
      thumbnail: json['thumbnail'] as String?,
      type: const StringToNameConverter().fromJson(json['type']),
      typeIcon: json['typeIcon'] as String?,
      subjectName: json['subjectName'] as String?,
      nodeName: json['nodeName'] as String?,
      gradeName: json['gradeName'] as String?,
      shareLink: json['shareLink'] as String?,
    );

Map<String, dynamic> _$LearningObjectItemToJson(LearningObjectItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'thumbnail': instance.thumbnail,
      'type': const StringToNameConverter().toJson(instance.type),
      'typeIcon': instance.typeIcon,
      'subjectName': instance.subjectName,
      'nodeName': instance.nodeName,
      'gradeName': instance.gradeName,
      'shareLink': instance.shareLink,
    };
