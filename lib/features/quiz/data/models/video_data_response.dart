import 'package:el_moasser_app/features/quiz/data/models/question_group_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'video_data_response.g.dart';
@JsonSerializable()
class VideoDataResponse {
  List<QuestionGroupModel>?questionGroupList;
  final VideoMetadata? videoMetadata;
  VideoDataResponse({this.questionGroupList, this.videoMetadata});
  factory VideoDataResponse.fromJson(Map<String, dynamic> json) =>
      _$VideoDataResponseFromJson(json);

  Map<String, dynamic> toJson() => _$VideoDataResponseToJson(this);

}
@JsonSerializable()
class VideoMetadata{

  @JsonKey(name: 'watermark_path')
  String? watermarkPath;

  @JsonKey(name: 'audio_opus_url')
  String? audioOpusUrl;

  @JsonKey(name: 'watermark_width')
  double? watermarkWidth;

  // @JsonKey(name: 'watermark_start')
  // final int? watermarkStart;
  //
  // @JsonKey(name: 'watermark_end')
  // final int? watermarkEnd;
  VideoMetadata({ this.watermarkPath,this.watermarkWidth,this.audioOpusUrl,/*this.watermarkEnd,this.watermarkStart*/});
  factory VideoMetadata.fromJson(Map<String, dynamic> json) =>
      _$VideoMetadataFromJson(json);

  Map<String, dynamic> toJson() => _$VideoMetadataToJson(this);
}
