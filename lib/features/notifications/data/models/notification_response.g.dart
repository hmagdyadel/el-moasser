// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NotificationsResponse _$NotificationsResponseFromJson(
  Map<String, dynamic> json,
) => NotificationsResponse(
  notifications: (json['value'] as List<dynamic>?)
      ?.map((e) => NotificationModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$NotificationsResponseToJson(
  NotificationsResponse instance,
) => <String, dynamic>{'value': instance.notifications};

NotificationModel _$NotificationModelFromJson(Map<String, dynamic> json) =>
    NotificationModel(
      id: json['id'] as String,
      title: json['title'] as String,
      body: json['body'] as String,
      userId: json['userId'] as String,
      gender: json['gender'] as String?,
      isViewed: json['isViewed'] as bool,
      createdAt: DateTime.parse(json['createdAt'] as String),
      iconPath: json['iconPath'] as String?,
      type: json['type'] as String?,
      fromUserId: json['fromUserId'] as String?,
      fromUserName: json['fromUserName'] as String?,
      fromUserImage: json['fromUserImage'] as String?,
      fromUserGender: json['fromUserGender'] as String?,
      referenceId: json['referenceId'] as String?,
      metadata: json['metadata'] as String?,
    );

Map<String, dynamic> _$NotificationModelToJson(NotificationModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'body': instance.body,
      'gender': instance.gender,
      'userId': instance.userId,
      'iconPath': instance.iconPath,
      'isViewed': instance.isViewed,
      'createdAt': instance.createdAt.toIso8601String(),
      'type': instance.type,
      'fromUserId': instance.fromUserId,
      'fromUserName': instance.fromUserName,
      'fromUserImage': instance.fromUserImage,
      'fromUserGender': instance.fromUserGender,
      'referenceId': instance.referenceId,
      'metadata': instance.metadata,
    };
