import 'package:json_annotation/json_annotation.dart';

part 'exam_details_response.g.dart';

/// Full quiz definition returned by GET /teacher/quizzes/{id}.
/// Wrapped by the standard ApiResponse envelope, so this models the `value`.
@JsonSerializable()
class ExamDetailsModel {
  final String? id;
  final String? name;
  final String? description;
  final bool? isRandomize;
  final bool? isArchived;
  final int? questionCount;
  final int? totalDuration;
  final String? createdAt;
  final String? courseQuizId;
  final DateTime? startDate;
  final int? numberOfDays;
  final DateTime? dueDate;
  final bool? isDraftDistribution;
  final String? status;
  final int? totalStudents;
  final int? solvedCount;
  final String? courseName;
  final String? subjectName;
  final String? gradeName;
  final String? termName;
  final List<ExamDetailQuestion>? questions;

  ExamDetailsModel({
    this.id,
    this.name,
    this.description,
    this.isRandomize,
    this.isArchived,
    this.questionCount,
    this.totalDuration,
    this.createdAt,
    this.courseQuizId,
    this.startDate,
    this.numberOfDays,
    this.dueDate,
    this.isDraftDistribution,
    this.status,
    this.totalStudents,
    this.solvedCount,
    this.courseName,
    this.subjectName,
    this.gradeName,
    this.termName,
    this.questions,
  });

  factory ExamDetailsModel.fromJson(Map<String, dynamic> json) =>
      _$ExamDetailsModelFromJson(json);

  Map<String, dynamic> toJson() => _$ExamDetailsModelToJson(this);
}

/// A single entry in the quiz's questions list: the ordering wrapper plus the
/// embedded question payload.
@JsonSerializable()
class ExamDetailQuestion {
  final String? questionId;
  final int? sortOrder;
  final ExamQuestion? question;

  ExamDetailQuestion({this.questionId, this.sortOrder, this.question});

  factory ExamDetailQuestion.fromJson(Map<String, dynamic> json) =>
      _$ExamDetailQuestionFromJson(json);

  Map<String, dynamic> toJson() => _$ExamDetailQuestionToJson(this);
}

@JsonSerializable()
class ExamQuestion {
  final String? id;
  final String? head;
  final String? body;
  final String? answerHint;
  final String? keywords;
  final int? duration;
  final int? level;
  final String? questionTypeId;
  final String? questionTypeName;
  final String? questionTypeCode;

  /// Non-null when the question originates from GPS/content (vs teacher-authored).
  final String? sourceContentQuestionId;
  final String? createdAt;
  final List<ExamAnswer>? answers;

  ExamQuestion({
    this.id,
    this.head,
    this.body,
    this.answerHint,
    this.keywords,
    this.duration,
    this.level,
    this.questionTypeId,
    this.questionTypeName,
    this.questionTypeCode,
    this.sourceContentQuestionId,
    this.createdAt,
    this.answers,
  });

  factory ExamQuestion.fromJson(Map<String, dynamic> json) =>
      _$ExamQuestionFromJson(json);

  Map<String, dynamic> toJson() => _$ExamQuestionToJson(this);
}

@JsonSerializable()
class ExamAnswer {
  final String? id;
  final String? body;
  final bool? isCorrect;
  final int? sortOrder;

  ExamAnswer({this.id, this.body, this.isCorrect, this.sortOrder});

  factory ExamAnswer.fromJson(Map<String, dynamic> json) =>
      _$ExamAnswerFromJson(json);

  Map<String, dynamic> toJson() => _$ExamAnswerToJson(this);
}
