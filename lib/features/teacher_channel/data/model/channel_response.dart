
import 'package:el_moasser_app/features/lesson_contents/data/models/lesson_contents_response.dart';
import 'package:json_annotation/json_annotation.dart';

part 'channel_response.g.dart';

@JsonSerializable()
class ChannelResponse {
  @JsonKey(name: "items")
  final List<MessageModel>? messages;
  int? page;
  int? pageSize;
  int? totalCount;
  bool? hasNextPage;
  bool? hasPreviousPage;
  int? totalPages;

  ChannelResponse({this.messages,this.hasNextPage,this.pageSize,this.hasPreviousPage,this.page,this.totalCount,this.totalPages});

  factory ChannelResponse.fromJson(Map<String, dynamic> json) => _$ChannelResponseFromJson(json);
  Map<String, dynamic> toJson() => _$ChannelResponseToJson(this);
}

@JsonSerializable()
class MessageModel {
  final String? id;
  final String? channelId;
  final String? text;
  final String? attachmentUrl;
  final LearningObjectModel? learningObject;
  final String? createdAt;
  final int? totalSeenCount;
  final int? totalReactionsCount;
  final int? myReaction;


  MessageModel({
    this.id,
    this.text,
    this.createdAt,
    this.totalReactionsCount,
    this.totalSeenCount,
    this.attachmentUrl,
    this.learningObject,
    this.myReaction,
    this.channelId,
  });

  factory MessageModel.fromJson(Map<String, dynamic> json) => _$MessageModelFromJson(json);
  Map<String, dynamic> toJson() => _$MessageModelToJson(this);
}
@JsonSerializable()
class ChannelModel{
  final String? id;
  final String? courseId;
  final String? courseName;
  final String? createdAt;

  ChannelModel({
    this.id,
    this.courseId,
    this.createdAt,
    this.courseName,
  });

  factory ChannelModel.fromJson(Map<String, dynamic> json) => _$ChannelModelFromJson(json);
  Map<String, dynamic> toJson() => _$ChannelModelToJson(this);
}