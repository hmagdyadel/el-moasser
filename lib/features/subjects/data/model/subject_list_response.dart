import 'package:json_annotation/json_annotation.dart';

import '../../../../core/models/subscribers_model.dart';
import '../../../../core/models/name_model.dart';
part 'subject_list_response.g.dart';

@JsonSerializable(explicitToJson: true)
class SubjectModel {
  final String? id;
  final String? name;

  Name? get descriptions => Name(ar: name, en: name);
  final String? colorCode;
  final String? secondColorCode;
  final String? iconPath;
  final String? libraryIconPath;
  //final int? minDegree;
  final int? maxDegree;
  final int? userDegree;
  final int? accessLevel;
  final String? info;
  final String? aiChatId;
  final bool? active;
  @JsonKey(readValue: _readGradeName)
  String? gradeName;
  @JsonKey(readValue: _readGradeId)
  String? gradeId;
  final TrackModel? track;
  final TermModel? term;
  final List<SubscriberModel>? subscribers;
  SubjectModel({
     this.id,
     this.name,
     this.colorCode,
     this.secondColorCode,
     this.aiChatId,
     this.iconPath,
     this.libraryIconPath,
     //this.minDegree,
     this.maxDegree,
     this.userDegree,
     this.accessLevel,
     this.info,
     this.active,
     this.track,
     this.term,
    this.gradeName,
    this.gradeId,
    this.subscribers,
  });

  factory SubjectModel.fromJson(Map<String, dynamic> json) =>
      _$SubjectModelFromJson(json);

  Map<String, dynamic> toJson() => _$SubjectModelToJson(this);
}

@JsonSerializable()
class TrackModel {
  final String? id;
  final String? name;
  final String? colorCode;
  final String? lang;
  final String? divisionId;
  final TrackEducationType? educationType;

  TrackModel({
    this.id,
    this.name,
    this.colorCode,
    this.lang,
    this.divisionId,
    this.educationType,
  });

  factory TrackModel.fromJson(Map<String, dynamic> json) {
    final normalizedJson = {
      ...json,
      'lang': json['lang'] ?? json['language'],
    };

    return _$TrackModelFromJson(normalizedJson);
  }

  Map<String, dynamic> toJson() => _$TrackModelToJson(this);
}

@JsonSerializable()
class TrackEducationType {
  final String? id;
  final String? name;

  TrackEducationType({this.id, this.name});

  factory TrackEducationType.fromJson(Map<String, dynamic> json) =>
      _$TrackEducationTypeFromJson(json);

  Map<String, dynamic> toJson() => _$TrackEducationTypeToJson(this);
}

class TermNameConverter implements JsonConverter<Name?, dynamic> {
  const TermNameConverter();

  @override
  Name? fromJson(dynamic json) {
    if (json == null) return null;
    if (json is Map) {
      return Name.fromJson(Map<String, dynamic>.from(json));
    }
    if (json is String) {
      return Name(ar: json, en: json);
    }
    return null;
  }

  @override
  dynamic toJson(Name? object) => object?.toJson();
}

@JsonSerializable(explicitToJson: true)
class TermModel {
  final String? id;
  final int? key;
  @TermNameConverter()
  final Name? name;
  final bool? active;

  TermModel({
     this.id,
    this.key,
     this.name,
     this.active,
  });

  factory TermModel.fromJson(Map<String, dynamic> json) =>
      _$TermModelFromJson(json);

  Map<String, dynamic> toJson() => _$TermModelToJson(this);

  Name? get descriptions => name ?? Name(ar: '', en: '');
}

Object? _readGradeName(Map json, String key) {
  if (json['gradeName'] != null) {
    return json['gradeName'];
  }
  final grade = json['grade'];
  if (grade is Map) {
    return grade['name'];
  }
  return null;
}

Object? _readGradeId(Map json, String key) {
  if (json['gradeId'] != null) {
    return json['gradeId'];
  }
  final grade = json['grade'];
  if (grade is Map) {
    return grade['id'];
  }
  return null;
}

