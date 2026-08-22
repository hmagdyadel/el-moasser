import 'package:el_moasser_app/features/lesson_contents/data/models/lesson_contents_response.dart';
import 'package:json_annotation/json_annotation.dart';

part 'subject_tree_response.g.dart';

@JsonSerializable()
class SubjectsTreeData {
  String? id;
  String? parentId;
  String? name;
  String? subjectCode;
  int? accessLevel;
  int? arrange;
  @JsonKey(name: "minDegree")
  int? studentDegree;
  int? maxDegree;
  int? totalMaxDegree;
  int? totalUserDegree;
  int? index;
  String? label;
  String? number;
  List<SubjectsTreeData>? children;
  bool? isCompleted;
  bool? hasLearningObjects;
  List<LearningObjectModel>? learningObjects;

  SubjectsTreeData({
    this.id,
    this.isCompleted,
    this.name,
    this.parentId,
    this.children,
    this.maxDegree,
    this.label,
    this.number,
    this.learningObjects,
    this.studentDegree,
    this.accessLevel,
    this.arrange,
    this.subjectCode,
    this.index,
    this.totalMaxDegree,
    this.totalUserDegree,
    this.hasLearningObjects,
  });

  factory SubjectsTreeData.fromJson(Map<String, dynamic> json) =>
      _$SubjectsTreeDataFromJson(json);

  Map<String, dynamic> toJson() => _$SubjectsTreeDataToJson(this);
}
