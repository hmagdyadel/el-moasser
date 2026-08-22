import 'package:json_annotation/json_annotation.dart';

part 'quiz_tracker_model.g.dart';

/// The tracker endpoint's `value` object: quiz meta + the per-student list.
@JsonSerializable()
class QuizTrackerResponse {
  final String? quizId;
  final String? quizName;
  final int? totalQuestions;
  final String? courseName;
  final String? subjectName;
  final String? gradeName;
  final List<QuizTrackerItem>? students;

  QuizTrackerResponse({
    this.quizId,
    this.quizName,
    this.totalQuestions,
    this.courseName,
    this.subjectName,
    this.gradeName,
    this.students,
  });

  factory QuizTrackerResponse.fromJson(Map<String, dynamic> json) =>
      _$QuizTrackerResponseFromJson(json);

  Map<String, dynamic> toJson() => _$QuizTrackerResponseToJson(this);
}

@JsonSerializable()
class QuizTrackerItem {
  final String? studentId;
  final String? studentName;
  final String? status;
  final String? actionDate;
  final String? submissionId;
  final num? scorePercentage;
  final String? profileImage;
  final String? gender;

  QuizTrackerItem({
    this.studentId,
    this.studentName,
    this.status,
    this.actionDate,
    this.submissionId,
    this.scorePercentage,
    this.profileImage,
    this.gender,
  });

  factory QuizTrackerItem.fromJson(Map<String, dynamic> json) =>
      _$QuizTrackerItemFromJson(json);

  Map<String, dynamic> toJson() => _$QuizTrackerItemToJson(this);
}
