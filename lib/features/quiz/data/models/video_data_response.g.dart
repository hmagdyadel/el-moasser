// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'video_data_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VideoDataResponse _$VideoDataResponseFromJson(Map<String, dynamic> json) =>
    VideoDataResponse(
      questionGroupList: (json['questionGroupList'] as List<dynamic>?)
          ?.map((e) => QuestionGroupModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      videoMetadata: json['videoMetadata'] == null
          ? null
          : VideoMetadata.fromJson(
              json['videoMetadata'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$VideoDataResponseToJson(VideoDataResponse instance) =>
    <String, dynamic>{
      'questionGroupList': instance.questionGroupList,
      'videoMetadata': instance.videoMetadata,
    };

VideoMetadata _$VideoMetadataFromJson(Map<String, dynamic> json) =>
    VideoMetadata(
      watermarkPath: json['watermark_path'] as String?,
      watermarkWidth: (json['watermark_width'] as num?)?.toDouble(),
      audioOpusUrl: json['audio_opus_url'] as String?,
    );

Map<String, dynamic> _$VideoMetadataToJson(VideoMetadata instance) =>
    <String, dynamic>{
      'watermark_path': instance.watermarkPath,
      'audio_opus_url': instance.audioOpusUrl,
      'watermark_width': instance.watermarkWidth,
    };
