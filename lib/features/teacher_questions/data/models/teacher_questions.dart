
import 'package:json_annotation/json_annotation.dart';

import 'teacher_question_model.dart';

part 'teacher_questions.g.dart';

@JsonSerializable()
class TeacherQuestionResponse {
  @JsonKey(name: 'items')
  final List<TeacherQuestionModel>? questionList;
  final int ? totalCount;
  final int ? pageNumber;
  final int ? pageSize;

  TeacherQuestionResponse({
    this.questionList,
    this.totalCount,
    this.pageSize,
    this.pageNumber

  });




  factory TeacherQuestionResponse.fromJson(Map<String, dynamic> json) =>
      _$TeacherQuestionResponseFromJson(json);

  Map<String, dynamic> toJson() => _$TeacherQuestionResponseToJson(this);
}
