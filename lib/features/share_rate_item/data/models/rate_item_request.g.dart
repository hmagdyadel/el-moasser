// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rate_item_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RateItemRequest _$RateItemRequestFromJson(Map<String, dynamic> json) =>
    RateItemRequest(
      rating: json['rating'] as String,
      comment: json['comment'] as String?,
    );

Map<String, dynamic> _$RateItemRequestToJson(RateItemRequest instance) =>
    <String, dynamic>{'rating': instance.rating, 'comment': ?instance.comment};
