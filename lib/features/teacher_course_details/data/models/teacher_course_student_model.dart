import 'package:json_annotation/json_annotation.dart';

import '../../../../core/models/subscribers_model.dart';

part 'teacher_course_student_model.g.dart';

@JsonSerializable()
class TeacherCourseStudentsResponse {
  final int? totalStudents;
  final List<TeacherCourseStudentModel>? students;

  TeacherCourseStudentsResponse({
    this.totalStudents,
    this.students,
  });

  factory TeacherCourseStudentsResponse.fromJson(Map<String, dynamic> json) =>
      _$TeacherCourseStudentsResponseFromJson(json);

  Map<String, dynamic> toJson() => _$TeacherCourseStudentsResponseToJson(this);
}

@JsonSerializable()
class TeacherCourseStudentModel {
  final String? studentId;
  final String? name;
  final String? profileImage;
  final String? gender;
  final int? assignmentsInteracted;
  final int? totalActiveAssignments;
  final num? assignmentInteractionPct;
  final int? quizzesInteracted;
  final int? totalActiveQuizzes;
  final num? quizInteractionPct;
  final num? quizTotalScore;
  final num? quizTotalMaxScore;
  final num? quizScorePct;
  final num? overallInteractionPct;

  TeacherCourseStudentModel({
    this.studentId,
    this.name,
    this.profileImage,
    this.gender,
    this.assignmentsInteracted,
    this.totalActiveAssignments,
    this.assignmentInteractionPct,
    this.quizzesInteracted,
    this.totalActiveQuizzes,
    this.quizInteractionPct,
    this.quizTotalScore,
    this.quizTotalMaxScore,
    this.quizScorePct,
    this.overallInteractionPct,
  });

  factory TeacherCourseStudentModel.fromJson(Map<String, dynamic> json) =>
      _$TeacherCourseStudentModelFromJson(json);

  Map<String, dynamic> toJson() => _$TeacherCourseStudentModelToJson(this);

  /// Maps this response model to a standard [SubscriberModel] used in the UI.
  SubscriberModel toSubscriberModel() {
    return SubscriberModel(
      id: studentId,
      identityUserId: studentId, // Fallback if UI needs it
      fullName: name,
      profileImage: profileImage,
      gender: gender,
      subscriberPoints: quizTotalScore?.toInt() ?? 0,
      maxCoursePoints: quizTotalMaxScore?.toInt() ?? 0,
      reactionRatio: overallInteractionPct?.toInt() ?? 0,
    );
  }
}
