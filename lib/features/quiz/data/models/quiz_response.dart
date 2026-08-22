import 'package:freezed_annotation/freezed_annotation.dart';

import 'question_model.dart';

part 'quiz_response.g.dart';
@JsonSerializable()
class QuizResponse {
  String? submissionId;
  String? quizId;
  String? quizName;
  String? dueDate;
  List<QuestionModel>?questions;

  QuizMetaDataModel? metadata;
  QuizResponse({this.submissionId, this.quizId, this.quizName, this.dueDate, this.questions,this.metadata});
  factory QuizResponse.fromJson(Map<String, dynamic> json) =>
      _$QuizResponseFromJson(json);

  Map<String, dynamic> toJson() => _$QuizResponseToJson(this);
  QuizResponse copyWith({
    String? submissionId,
    String? quizId,
    String? quizName,
    String? dueDate,
    List<QuestionModel>? questions,
    QuizMetaDataModel? metaData,
  }) {
    return QuizResponse(
      submissionId: submissionId ?? this.submissionId,
      quizId: quizId ?? this.quizId,
      quizName: quizName ?? this.quizName,
      dueDate: dueDate ?? this.dueDate,
      questions: questions ?? this.questions,
      metadata: metaData ?? metadata,
    );
  }
}

@JsonSerializable()
class QuizMetaDataModel{
  int?duration;
  int?freeAttempts;
  int?deductionPoints;
  QuizMetaDataModel({this.duration,this.freeAttempts,this.deductionPoints});
  factory QuizMetaDataModel.fromJson(Map<String, dynamic> json) =>
      _$QuizMetaDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$QuizMetaDataModelToJson(this);
}
