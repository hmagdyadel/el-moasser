import 'package:json_annotation/json_annotation.dart';

part 'reels_response.g.dart';

@JsonSerializable()
class ReelsResponse {
  List<ReelsModel>? items;
  MetaDataModel? meta;

  ReelsResponse({this.items, this.meta});

  factory ReelsResponse.fromJson(Map<String, dynamic> json) =>
      _$ReelsResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ReelsResponseToJson(this);
}

@JsonSerializable()
class ReelsModel {
  String? id;
  String? title;
  String? description;
  String? code;
  ButtonConfigModel? buttonConfig;
  String? videoUrl;
  String? thumbnailUrl;
  bool? isViewed;

  //bool? hasBtn;

  ReelsModel({
    this.id,
    this.code,
    this.title,
    this.description,
    this.buttonConfig,
    this.videoUrl,
    this.thumbnailUrl,
    this.isViewed,
  });

  factory ReelsModel.fromJson(Map<String, dynamic> json) =>
      _$ReelsModelFromJson(json);

  Map<String, dynamic> toJson() => _$ReelsModelToJson(this);
}

@JsonSerializable()
class MetaDataModel {
  int? currentPage;
  int? totalPages;
  int? perPage;
  int? totalCount;
  int? nextPage;
  int? previousPage;
  int? lastPage;

  MetaDataModel({
    this.currentPage,
    this.totalPages,
    this.perPage,
    this.totalCount,
    this.nextPage,
    this.previousPage,
    this.lastPage,
  });

  factory MetaDataModel.fromJson(Map<String, dynamic> json) =>
      _$MetaDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$MetaDataModelToJson(this);
}

// ✅ NEW: ButtonConfig model to handle the button object
@JsonSerializable()
class ButtonConfigModel {
  String? title;
  String? actionUrl;
  String? modelId;
  int? buttonTypeId;
  bool? isInternal;

  ButtonConfigModel({
    this.title,
    this.actionUrl,
    this.modelId,
    this.buttonTypeId,
    this.isInternal,
  });

  factory ButtonConfigModel.fromJson(Map<String, dynamic> json) =>
      _$ButtonConfigModelFromJson(json);

  Map<String, dynamic> toJson() => _$ButtonConfigModelToJson(this);
}
