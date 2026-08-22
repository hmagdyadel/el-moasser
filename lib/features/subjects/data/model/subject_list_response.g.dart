// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subject_list_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SubjectModel _$SubjectModelFromJson(Map<String, dynamic> json) => SubjectModel(
  id: json['id'] as String?,
  name: json['name'] as String?,
  colorCode: json['colorCode'] as String?,
  secondColorCode: json['secondColorCode'] as String?,
  aiChatId: json['aiChatId'] as String?,
  iconPath: json['iconPath'] as String?,
  libraryIconPath: json['libraryIconPath'] as String?,
  maxDegree: (json['maxDegree'] as num?)?.toInt(),
  userDegree: (json['userDegree'] as num?)?.toInt(),
  accessLevel: (json['accessLevel'] as num?)?.toInt(),
  info: json['info'] as String?,
  active: json['active'] as bool?,
  track: json['track'] == null
      ? null
      : TrackModel.fromJson(json['track'] as Map<String, dynamic>),
  term: json['term'] == null
      ? null
      : TermModel.fromJson(json['term'] as Map<String, dynamic>),
  gradeName: _readGradeName(json, 'gradeName') as String?,
  gradeId: _readGradeId(json, 'gradeId') as String?,
  subscribers: (json['subscribers'] as List<dynamic>?)
      ?.map((e) => SubscriberModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$SubjectModelToJson(SubjectModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'colorCode': instance.colorCode,
      'secondColorCode': instance.secondColorCode,
      'iconPath': instance.iconPath,
      'libraryIconPath': instance.libraryIconPath,
      'maxDegree': instance.maxDegree,
      'userDegree': instance.userDegree,
      'accessLevel': instance.accessLevel,
      'info': instance.info,
      'aiChatId': instance.aiChatId,
      'active': instance.active,
      'gradeName': instance.gradeName,
      'gradeId': instance.gradeId,
      'track': instance.track?.toJson(),
      'term': instance.term?.toJson(),
      'subscribers': instance.subscribers?.map((e) => e.toJson()).toList(),
    };

TrackModel _$TrackModelFromJson(Map<String, dynamic> json) => TrackModel(
  id: json['id'] as String?,
  name: json['name'] as String?,
  colorCode: json['colorCode'] as String?,
  lang: json['lang'] as String?,
  divisionId: json['divisionId'] as String?,
  educationType: json['educationType'] == null
      ? null
      : TrackEducationType.fromJson(
          json['educationType'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$TrackModelToJson(TrackModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'colorCode': instance.colorCode,
      'lang': instance.lang,
      'divisionId': instance.divisionId,
      'educationType': instance.educationType,
    };

TrackEducationType _$TrackEducationTypeFromJson(Map<String, dynamic> json) =>
    TrackEducationType(
      id: json['id'] as String?,
      name: json['name'] as String?,
    );

Map<String, dynamic> _$TrackEducationTypeToJson(TrackEducationType instance) =>
    <String, dynamic>{'id': instance.id, 'name': instance.name};

TermModel _$TermModelFromJson(Map<String, dynamic> json) => TermModel(
  id: json['id'] as String?,
  key: (json['key'] as num?)?.toInt(),
  name: const TermNameConverter().fromJson(json['name']),
  active: json['active'] as bool?,
);

Map<String, dynamic> _$TermModelToJson(TermModel instance) => <String, dynamic>{
  'id': instance.id,
  'key': instance.key,
  'name': const TermNameConverter().toJson(instance.name),
  'active': instance.active,
};
