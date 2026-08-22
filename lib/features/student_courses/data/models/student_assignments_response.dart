import 'package:json_annotation/json_annotation.dart';

import '../../../subjects/data/model/subject_list_response.dart';
import '../../../teacher_homework/data/model/homework_model.dart';


part 'student_assignments_response.g.dart';

@JsonSerializable(explicitToJson: true)
class StudentAssignmentsResponseModel {
  final SubjectModel? subject;
  final List<HomeworkItemModel>? assignments;

  StudentAssignmentsResponseModel({
    this.subject,
    this.assignments,
  });

  factory StudentAssignmentsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$StudentAssignmentsResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$StudentAssignmentsResponseModelToJson(this);
}
