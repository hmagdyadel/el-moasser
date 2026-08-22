import 'package:json_annotation/json_annotation.dart';

part 'teacher_subject_model.g.dart';

@JsonSerializable()
class TeacherSubjectModel {
  final String trackId;
  final String stageId;

  TeacherSubjectModel({required this.trackId, required this.stageId});

  factory TeacherSubjectModel.fromJson(Map<String, dynamic> json) =>
      _$TeacherSubjectModelFromJson(json);

  Map<String, dynamic> toJson() => _$TeacherSubjectModelToJson(this);
}
