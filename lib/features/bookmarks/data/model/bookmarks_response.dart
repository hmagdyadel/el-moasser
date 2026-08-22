import 'dart:convert';

import 'package:json_annotation/json_annotation.dart';

import '../../../../core/models/name_model.dart';

part 'bookmarks_response.g.dart';

@JsonSerializable()
class BookmarksResponse {
  final List<LearningObjectSubject>? attachments;
  final List<LearningObjectSubject>? dictionary;
  final List<LearningObjectSubject>? videos;
  final List<LearningObjectSubject>? interactiveElements;
  final List<LearningObjectSubject>? assessments;

  BookmarksResponse({
    this.attachments,
    this.dictionary,
    this.videos,
    this.interactiveElements,
    this.assessments,
  });

  factory BookmarksResponse.fromJson(Map<String, dynamic> json) =>
      _$BookmarksResponseFromJson(json);

  Map<String, dynamic> toJson() => _$BookmarksResponseToJson(this);
}

@JsonSerializable()
class LearningObjectSubject {
  final String? subjectId;
  final String? subjectName;
  final String? subjectIcon;
  final String? languageCode;
  @StringToNameConverter()
  final Name? termName;
  final List<LearningObjectItem>? items;

  LearningObjectSubject({
    this.subjectId,
    this.subjectName,
    this.languageCode,
    this.subjectIcon,
    this.termName,
    this.items,
  });

  factory LearningObjectSubject.fromJson(Map<String, dynamic> json) =>
      _$LearningObjectSubjectFromJson(json);

  Map<String, dynamic> toJson() => _$LearningObjectSubjectToJson(this);
}

@JsonSerializable()
class LearningObjectItem {
  final String? id;
  final String? title;
  final String? thumbnail;
  @StringToNameConverter()
  final Name? type;

  final String? typeIcon;
  final String? subjectName;
  final String? nodeName;
  final String? gradeName;
  final String? shareLink;

  LearningObjectItem({
    this.id,
    this.title,
    this.thumbnail,
    this.type,
    this.typeIcon,
    this.subjectName,
    this.nodeName,
    this.gradeName,
    this.shareLink,
  });

  factory LearningObjectItem.fromJson(Map<String, dynamic> json) =>
      _$LearningObjectItemFromJson(json);

  Map<String, dynamic> toJson() => _$LearningObjectItemToJson(this);


}


class StringToNameConverter implements JsonConverter<Name?, dynamic> {
  const StringToNameConverter();

  @override
  Name? fromJson(dynamic value) {
    if (value == null) return null;

    if (value is Map<String, dynamic>) {
      return Name.fromJson(value);
    }

    if (value is String) {
      // لو String عادي مثل "pdf"
      if (!value.trim().startsWith('{')) {
        return Name(
          ar: value,
          en: value,
        );
      }

      // لو String عبارة عن JSON
      try {
        return Name.fromJson(
          jsonDecode(value) as Map<String, dynamic>,
        );
      } catch (_) {
        return Name(
          ar: value,
          en: value,
        );
      }
    }

    return null;
  }

  @override
  dynamic toJson(Name? object) => object?.toJson();
}