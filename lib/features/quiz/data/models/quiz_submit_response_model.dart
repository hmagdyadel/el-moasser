
import 'package:freezed_annotation/freezed_annotation.dart';

part 'quiz_submit_response_model.g.dart';
@JsonSerializable()
class QuizSubmitResponseModel {
  // GPS quizzes return correctCount/incorrectCount/userDegree/maxDegree, while
  // course (teacher) quizzes return totalCorrect/totalIncorrect/score/maxScore.
  // Read whichever the response provides so both flows show the right numbers.
  @JsonKey(readValue: _readCorrectCount)
  int?correctCount;
  @JsonKey(readValue: _readIncorrectCount)
  int?incorrectCount;
  List<String>?correctQuestionIds;
  List<String>?incorrectQuestionIds;
  @JsonKey(readValue: _readUserDegree)
  int? userDegree;
  @JsonKey(readValue: _readMaxDegree)
  int? maxDegree;
  @JsonKey(name: "lastAttempts")
  List<PreviousSolveAttemptsModel>?previousSolveAttempts;
  QuizSubmitResponseModel({this.correctCount,this.correctQuestionIds,this.previousSolveAttempts,this.incorrectCount,this.incorrectQuestionIds,this.maxDegree,this.userDegree});
  factory QuizSubmitResponseModel.fromJson(Map<String, dynamic> json) =>
      _$QuizSubmitResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$QuizSubmitResponseModelToJson(this);

  static int? _asInt(Object? v) => v is num ? v.toInt() : null;
  static Object? _readCorrectCount(Map json, String key) =>
      _asInt(json['correctCount'] ?? json['totalCorrect']);
  static Object? _readIncorrectCount(Map json, String key) =>
      _asInt(json['incorrectCount'] ?? json['totalIncorrect']);
  static Object? _readUserDegree(Map json, String key) =>
      _asInt(json['userDegree'] ?? json['score']);
  static Object? _readMaxDegree(Map json, String key) =>
      _asInt(json['maxDegree'] ?? json['maxScore']);
}


@JsonSerializable()
class PreviousSolveAttemptsModel {
  int?userDegree;
  String?solvedAt;
  PreviousSolveAttemptsModel({this.solvedAt,this.userDegree});
  factory PreviousSolveAttemptsModel.fromJson(Map<String, dynamic> json) =>
      _$PreviousSolveAttemptsModelFromJson(json);

  Map<String, dynamic> toJson() => _$PreviousSolveAttemptsModelToJson(this);
}