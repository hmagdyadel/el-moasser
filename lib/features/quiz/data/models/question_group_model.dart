

import 'package:el_moasser_app/features/quiz/data/models/question_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'question_group_model.g.dart';

@JsonSerializable()
class QuestionGroupModel{
  int? stopAt;
  int? backTo;
  bool? required;
  bool? branchingQuestion;
  List<QuestionModel>?questions;
  QuestionGroupModel({required this.stopAt,required this.backTo,this.required,this.branchingQuestion,required this.questions});
factory QuestionGroupModel.fromJson(Map<String, dynamic> json) =>
_$QuestionGroupModelFromJson(json);

Map<String, dynamic> toJson() => _$QuestionGroupModelToJson(this);

}

