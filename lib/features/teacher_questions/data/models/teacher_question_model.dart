import 'package:json_annotation/json_annotation.dart';

part 'teacher_question_model.g.dart';

@JsonSerializable()
class TeacherQuestionModel {
 final String? id;
 int order;
 final String? head;
 final String? body;
 final String? answerHint;
 final String? keywords;
 final int? duration;
 final int? level;
 final int? degree;
 @JsonKey(name: 'answers')
 final List<ChoiceModel> ?choicesList;
  bool isSelected;

 TeacherQuestionModel({
    this.id,
    this.choicesList,
    this.isSelected=false,
    this.body,
    this.answerHint,
    this.duration,
    this.head,
    this.keywords,
    this.order=0,
    this.level,
    this.degree,
  });

  factory TeacherQuestionModel.fromJson(Map<String, dynamic> json) =>
      _$TeacherQuestionModelFromJson(json);

  Map<String, dynamic> toJson() => _$TeacherQuestionModelToJson(this);
}
@JsonSerializable()
class ChoiceModel{
 final String? id;
 final String? answer;
 bool isCorrect;
 int? sortOrder;
 ChoiceModel({
  this.id,
  this.sortOrder,
  required this.answer,
  required this.isCorrect,

 });
 factory ChoiceModel.fromJson(Map<String, dynamic> json) {
   return ChoiceModel(
     id: json['id'] as String?,
     answer: json['answer'] ?? json['body'],
     isCorrect: json['isCorrect'] as bool,
     sortOrder: json['sortOrder'] as int?,
   );
 }

 Map<String, dynamic> toJson() => _$ChoiceModelToJson(this);
}