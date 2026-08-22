
import 'package:freezed_annotation/freezed_annotation.dart';

part 'course_exam_response.g.dart';

@JsonSerializable()
class CourseExamResponse{
  int? totalCount;
  @JsonKey(name:'items')
  List<CourseQuizModel>?quizzes;
  CourseExamResponse({this.totalCount,this.quizzes});
  factory CourseExamResponse.fromJson(Map<String, dynamic> json) =>
      _$CourseExamResponseFromJson(json);

  Map<String, dynamic> toJson() => _$CourseExamResponseToJson(this);
}
@JsonSerializable()
class CourseQuizModel{
  String? courseQuizId;
  String? studentQuizId;
  String? description;
  int? totalDuration;
  String? quizId;
  String? quizName;
  DateTime? startDate;
  DateTime? dueDate;
  DateTime? submittedAt;
  int ? numberOfDays;
  int ? hoursRemaining;
  int ? daysRemaining;
  bool ? isDirectSend;
  bool ? isSubmitted;
  String ? trackerStatus;
  double? scorePercent;
  double? score;
  double? maxScore;
  CourseQuizModel({
    this.dueDate,this.startDate,this.courseQuizId,this.description,this.daysRemaining,this.hoursRemaining,this.isDirectSend,this.isSubmitted,
    this.maxScore,this.numberOfDays,this.quizId,this.quizName,this.score,this.scorePercent,this.studentQuizId,this.submittedAt,this.trackerStatus,
});
  factory CourseQuizModel.fromJson(Map<String, dynamic> json) =>
      _$CourseQuizModelFromJson(json);

  Map<String, dynamic> toJson() => _$CourseQuizModelToJson(this);
}
