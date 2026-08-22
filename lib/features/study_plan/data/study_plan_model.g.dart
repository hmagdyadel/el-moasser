// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'study_plan_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StudyPlanModel _$StudyPlanModelFromJson(Map<String, dynamic> json) =>
    StudyPlanModel(
      id: json['id'] as String?,
      name: json['name'] as String?,
      months: (json['months'] as List<dynamic>?)
          ?.map((e) => MonthStudyModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$StudyPlanModelToJson(StudyPlanModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'months': instance.months,
    };

MonthStudyModel _$MonthStudyModelFromJson(Map<String, dynamic> json) =>
    MonthStudyModel(
      monthCode: json['monthCode'] as String?,
      monthName: json['monthName'] == null
          ? null
          : Name.fromJson(json['monthName'] as Map<String, dynamic>),
      weeksList: (json['weeksList'] as List<dynamic>?)
          ?.map((e) => WeekStudyModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$MonthStudyModelToJson(MonthStudyModel instance) =>
    <String, dynamic>{
      'monthCode': instance.monthCode,
      'monthName': instance.monthName,
      'weeksList': instance.weeksList,
    };

WeekStudyModel _$WeekStudyModelFromJson(Map<String, dynamic> json) =>
    WeekStudyModel(
      weekName: json['weekName'] == null
          ? null
          : Name.fromJson(json['weekName'] as Map<String, dynamic>),
      isCurrentWeek: json['isCurrentWeek'] as bool?,
      hasLos: json['hasLos'] as bool?,
      isCompleted: json['isCompleted'] as bool?,
      labelsList: (json['labelsList'] as List<dynamic>?)
          ?.map((e) => LabelModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      id: json['id'] as String?,
    );

Map<String, dynamic> _$WeekStudyModelToJson(WeekStudyModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'weekName': instance.weekName,
      'isCurrentWeek': instance.isCurrentWeek,
      'hasLos': instance.hasLos,
      'isCompleted': instance.isCompleted,
      'labelsList': instance.labelsList,
    };

LabelModel _$LabelModelFromJson(Map<String, dynamic> json) => LabelModel(
  labelName: json['labelName'] as String?,
  id: json['id'] as String?,
  losList: (json['losList'] as List<dynamic>?)
      ?.map((e) => LearningObjectModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$LabelModelToJson(LabelModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'labelName': instance.labelName,
      'losList': instance.losList,
    };
