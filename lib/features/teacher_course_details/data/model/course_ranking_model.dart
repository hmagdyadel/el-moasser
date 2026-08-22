import 'package:json_annotation/json_annotation.dart';

part 'course_ranking_model.g.dart';

@JsonSerializable()
class CourseRankingStudent {
  final int? rank;
  final String? id;
  final String? name;
  @JsonKey(name: 'profileImage')
  final String? profileImage;
  final String? gender; // "male" | "female"
  @JsonKey(name: 'totalScore')
  final int? score;
  @JsonKey(name: 'maxScore')
  final int? totalScore;

  const CourseRankingStudent({
    this.rank,
    this.id,
    this.name,
    this.profileImage,
    this.gender,
    this.score,
    this.totalScore,
  });

  factory CourseRankingStudent.fromJson(Map<String, dynamic> json) =>
      _$CourseRankingStudentFromJson(json);

  Map<String, dynamic> toJson() => _$CourseRankingStudentToJson(this);
}

@JsonSerializable()
class CourseRankingResponse {
  @JsonKey(name: 'users')
  final List<CourseRankingStudent>? students;
  final int? myRank;
  final int? myTotalScore;
  final int? myMaxScore;
  final num? myPercentage;
  final String? filter;

  const CourseRankingResponse({
    this.students,
    this.myRank,
    this.myTotalScore,
    this.myMaxScore,
    this.myPercentage,
    this.filter,
  });

  factory CourseRankingResponse.fromJson(Map<String, dynamic> json) =>
      _$CourseRankingResponseFromJson(json);

  Map<String, dynamic> toJson() => _$CourseRankingResponseToJson(this);

  // Helper getters for compatibility
  CourseRankingStudent? get currentUserRank => (myRank != null && myRank! > 0)
      ? CourseRankingStudent(
          rank: myRank,
          score: myTotalScore,
          totalScore: myMaxScore,
        )
      : null;

  List<CourseRankingStudent> get topThree =>
      (students ?? []).take(3).toList();

  List<CourseRankingStudent> get remainingList =>
      (students ?? []).skip(3).toList();
}
