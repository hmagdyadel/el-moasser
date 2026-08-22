import 'package:el_moasser_app/core/models/name_model.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../lesson_contents/data/models/lesson_contents_response.dart';

part 'study_plan_model.g.dart';

@JsonSerializable()
class StudyPlanModel {
  final String? id;
  final String? name;
  final List<MonthStudyModel>? months;
  StudyPlanModel({
    this.id,
    this.name,
    this.months,
  });
  factory StudyPlanModel.fromJson(Map<String, dynamic> json) =>_$StudyPlanModelFromJson(json);
  Map<String, dynamic> toJson() => _$StudyPlanModelToJson(this);

}

@JsonSerializable()
class MonthStudyModel {
  final String? monthCode;
  final Name? monthName;
  final List<WeekStudyModel>? weeksList;

  MonthStudyModel({this.monthCode, this.monthName, this.weeksList });

  factory MonthStudyModel.fromJson(Map<String, dynamic> json) =>
      _$MonthStudyModelFromJson(json);

  Map<String, dynamic> toJson() => _$MonthStudyModelToJson(this);
}

@JsonSerializable()
class WeekStudyModel {
  final String? id;
  final Name? weekName;
  final bool? isCurrentWeek;
  final bool? hasLos;
  final bool? isCompleted;
  final List<LabelModel>? labelsList;

  WeekStudyModel({
    this.weekName,
     this.isCurrentWeek,
     this.hasLos,
     this.isCompleted,
    this.labelsList,
    this.id,

  });

  factory WeekStudyModel.fromJson(Map<String, dynamic> json) =>
      _$WeekStudyModelFromJson(json);

  Map<String, dynamic> toJson() => _$WeekStudyModelToJson(this);
}

@JsonSerializable()
class LabelModel {
  final String? id;
  final String? labelName;
  List<LearningObjectModel>? losList;

  LabelModel({this.labelName, this.id,this.losList});

  factory LabelModel.fromJson(Map<String, dynamic> json) =>
      _$LabelModelFromJson(json);

  Map<String, dynamic> toJson() => _$LabelModelToJson(this);
}
