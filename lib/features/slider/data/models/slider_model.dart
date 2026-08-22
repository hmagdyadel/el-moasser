import 'package:json_annotation/json_annotation.dart';

import '../../domain/entities/slider_entity.dart';

part 'slider_model.g.dart';

@JsonSerializable()
class SliderModel extends SliderEntity {
  const SliderModel({
    super.id,
    super.title,
    super.image,
    super.type,
    super.subtitle,
    super.offer,
    super.backGroundColor,
    super.isExternal,
    super.link,
    super.loId,
  });

  factory SliderModel.fromJson(Map<String, dynamic> json) =>
      _$SliderModelFromJson(json);

  Map<String, dynamic> toJson() => _$SliderModelToJson(this);

  /// Maps a DTO to a pure domain entity.
  SliderEntity toEntity() => SliderEntity(
        id: id,
        title: title,
        image: image,
        type: type,
        subtitle: subtitle,
        offer: offer,
        backGroundColor: backGroundColor,
        isExternal: isExternal,
        link: link,
        loId: loId,
      );

  /// Maps a domain entity to a DTO.
  factory SliderModel.fromEntity(SliderEntity entity) => SliderModel(
        id: entity.id,
        title: entity.title,
        image: entity.image,
        type: entity.type,
        subtitle: entity.subtitle,
        offer: entity.offer,
        backGroundColor: entity.backGroundColor,
        isExternal: entity.isExternal,
        link: entity.link,
        loId: entity.loId,
      );
}