// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'channel_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ChannelResponse _$ChannelResponseFromJson(Map<String, dynamic> json) =>
    ChannelResponse(
      messages: (json['items'] as List<dynamic>?)
          ?.map((e) => MessageModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      hasNextPage: json['hasNextPage'] as bool?,
      pageSize: (json['pageSize'] as num?)?.toInt(),
      hasPreviousPage: json['hasPreviousPage'] as bool?,
      page: (json['page'] as num?)?.toInt(),
      totalCount: (json['totalCount'] as num?)?.toInt(),
      totalPages: (json['totalPages'] as num?)?.toInt(),
    );

Map<String, dynamic> _$ChannelResponseToJson(ChannelResponse instance) =>
    <String, dynamic>{
      'items': instance.messages,
      'page': instance.page,
      'pageSize': instance.pageSize,
      'totalCount': instance.totalCount,
      'hasNextPage': instance.hasNextPage,
      'hasPreviousPage': instance.hasPreviousPage,
      'totalPages': instance.totalPages,
    };

MessageModel _$MessageModelFromJson(Map<String, dynamic> json) => MessageModel(
  id: json['id'] as String?,
  text: json['text'] as String?,
  createdAt: json['createdAt'] as String?,
  totalReactionsCount: (json['totalReactionsCount'] as num?)?.toInt(),
  totalSeenCount: (json['totalSeenCount'] as num?)?.toInt(),
  attachmentUrl: json['attachmentUrl'] as String?,
  learningObject: json['learningObject'] == null
      ? null
      : LearningObjectModel.fromJson(
          json['learningObject'] as Map<String, dynamic>,
        ),
  myReaction: (json['myReaction'] as num?)?.toInt(),
  channelId: json['channelId'] as String?,
);

Map<String, dynamic> _$MessageModelToJson(MessageModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'channelId': instance.channelId,
      'text': instance.text,
      'attachmentUrl': instance.attachmentUrl,
      'learningObject': instance.learningObject,
      'createdAt': instance.createdAt,
      'totalSeenCount': instance.totalSeenCount,
      'totalReactionsCount': instance.totalReactionsCount,
      'myReaction': instance.myReaction,
    };

ChannelModel _$ChannelModelFromJson(Map<String, dynamic> json) => ChannelModel(
  id: json['id'] as String?,
  courseId: json['courseId'] as String?,
  createdAt: json['createdAt'] as String?,
  courseName: json['courseName'] as String?,
);

Map<String, dynamic> _$ChannelModelToJson(ChannelModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'courseId': instance.courseId,
      'courseName': instance.courseName,
      'createdAt': instance.createdAt,
    };
