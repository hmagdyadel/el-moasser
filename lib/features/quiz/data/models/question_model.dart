import 'package:freezed_annotation/freezed_annotation.dart';

part 'question_model.g.dart';
@JsonSerializable()
class QuestionModel{
  String? id;
  String? head;
  String? body;
  String? answerHint;
  String? answerSteps;
  List<AnswerModel>?answers;
 // bool multiSelection;
  QuestionModel({  this.id,
    this.head,
    this.body,
    this.answerHint,
    this.answerSteps,
    this.answers,
  });
  // dynamic calculation
  bool get multiSelection {
    final correctCount = answers?.where((a) => a.isCorrect == true).length ?? 0;
    return correctCount > 1;
  }

  factory QuestionModel.fromJson(Map<String, dynamic> json) =>
      _$QuestionModelFromJson(json);

  Map<String, dynamic> toJson() => _$QuestionModelToJson(this);
}
@JsonSerializable()
class AnswerModel{
  String? id;
  String? answer;
  String? letter;
  bool? isCorrect;
  int? startAt;
  AnswerModel({this.id,this.answer,this.isCorrect,this.letter,this.startAt});

  factory AnswerModel.fromJson(Map<String, dynamic> json) {
    final answer = (json['answer'] as String?)??json['body']as String? ;

    return AnswerModel(
      id: json['id'],
      answer:answer,
      letter: json['letter'],
      isCorrect: json['isCorrect'],
      startAt: json['startAt'],
    );
  }

  Map<String, dynamic> toJson() => _$AnswerModelToJson(this);


}