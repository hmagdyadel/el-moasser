// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'claim_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ClaimResponseModel _$ClaimResponseModelFromJson(Map<String, dynamic> json) =>
    ClaimResponseModel(
      pointsAwarded: (json['pointsAwarded'] as num?)?.toInt(),
      totalPoints: (json['totalPoints'] as num?)?.toInt(),
    );

Map<String, dynamic> _$ClaimResponseModelToJson(ClaimResponseModel instance) =>
    <String, dynamic>{
      'pointsAwarded': ?instance.pointsAwarded,
      'totalPoints': ?instance.totalPoints,
    };
