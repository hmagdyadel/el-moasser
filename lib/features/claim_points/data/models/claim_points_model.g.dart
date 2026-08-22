// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'claim_points_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ClaimPointsModel _$ClaimPointsModelFromJson(Map<String, dynamic> json) =>
    ClaimPointsModel(
      sourceId: json['sourceId'] as String?,
      isLO: json['isLO'] as bool?,
      watchedDuration: 0,
      videoDuration: 0,
    );

Map<String, dynamic> _$ClaimPointsModelToJson(ClaimPointsModel instance) =>
    <String, dynamic>{
      'sourceId': instance.sourceId,
      'isLO': instance.isLO,
      'details': instance.details,
    };
