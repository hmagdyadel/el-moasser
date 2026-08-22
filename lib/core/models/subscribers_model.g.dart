// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subscribers_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SubscriberModel _$SubscriberModelFromJson(Map<String, dynamic> json) =>
    SubscriberModel(
      id: json['id'] as String?,
      identityUserId: json['identityUserId'] as String?,
      gradeId: json['gradeId'] as String?,
      fullName: json['fullName'] as String?,
      profileImage: json['profileImage'] as String?,
      gender: json['gender'] as String?,
      subscriberPoints: (json['subscriberPoints'] as num?)?.toInt(),
      maxCoursePoints: (json['maxCoursePoints'] as num?)?.toInt(),
      reactionRatio: (json['reactionRatio'] as num?)?.toInt(),
    );

Map<String, dynamic> _$SubscriberModelToJson(SubscriberModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'identityUserId': instance.identityUserId,
      'gradeId': instance.gradeId,
      'fullName': instance.fullName,
      'profileImage': instance.profileImage,
      'gender': instance.gender,
      'subscriberPoints': instance.subscriberPoints,
      'maxCoursePoints': instance.maxCoursePoints,
      'reactionRatio': instance.reactionRatio,
    };
