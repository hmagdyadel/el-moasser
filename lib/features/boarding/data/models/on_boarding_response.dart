import 'package:el_moasser_app/core/models/name_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'on_boarding_response.g.dart';

@JsonSerializable()
class OnBoardingModel {
  String? id;
  String? code;
  Name? descriptions;
  String? parentId;
  OnBoardingMetadata? metadata;
  bool? active;

  OnBoardingModel({
    required this.id,
    required this.code,
    required this.descriptions,
    required this.parentId,
    this.metadata,
    this.active,
  });

  Map<String, dynamic> toJson() => _$OnBoardingModelToJson(this);

  factory OnBoardingModel.fromJson(Map<String, dynamic> json) =>
      _$OnBoardingModelFromJson(json);
}

@JsonSerializable()
class OnBoardingMetadata {
  int? appId;

  @JsonKey(name: "imagePath")
  String? imagePath;

  Name? description;

  OnBoardingMetadata({
    this.appId,
    this.imagePath,
    this.description,
  });

  Map<String, dynamic> toJson() => _$OnBoardingMetadataToJson(this);

  factory OnBoardingMetadata.fromJson(Map<String, dynamic> json) =>
      _$OnBoardingMetadataFromJson(json);
}