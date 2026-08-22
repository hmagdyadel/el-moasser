// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'slider_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SliderModel _$SliderModelFromJson(Map<String, dynamic> json) => SliderModel(
  id: json['id'] as String?,
  title: json['title'] as String?,
  image: json['image'] as String?,
  type: json['type'] as String?,
  subtitle: json['subtitle'] as String?,
  offer: json['offer'] as String?,
  backGroundColor: json['backGroundColor'] as String?,
  isExternal: (json['isExternal'] as num?)?.toInt(),
  link: json['link'] as String?,
  loId: json['loId'] as String?,
);

Map<String, dynamic> _$SliderModelToJson(SliderModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'image': instance.image,
      'type': instance.type,
      'subtitle': instance.subtitle,
      'offer': instance.offer,
      'backGroundColor': instance.backGroundColor,
      'isExternal': instance.isExternal,
      'link': instance.link,
      'loId': instance.loId,
    };
