import 'package:json_annotation/json_annotation.dart';
part 'send_exam_args.g.dart';

@JsonSerializable(includeIfNull: false)
class SendExamArgs {
  String name;
  String description;
  bool isRandomize;
  bool isDraft;
  List<Map<String,dynamic>>? contentQuestions;
  List<Map<String,dynamic>>? questions;
  List<String>? courseIds;

  int? numberOfDays;
  String? startDate;
  String? dueDate;
  SendExamArgs(
  {
    required this.name,
    required this.description,
    required this.isRandomize,
    required this.isDraft,
     this.contentQuestions,
     this.questions,
    required this.courseIds,
    required this.numberOfDays,
     this.startDate,
     this.dueDate,

  }
      );

  factory SendExamArgs.fromJson(Map<String, dynamic> json) => _$SendExamArgsFromJson(json);
  Map<String, dynamic> toJson() => _$SendExamArgsToJson(this);
}