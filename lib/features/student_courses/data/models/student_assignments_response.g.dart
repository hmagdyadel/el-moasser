// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student_assignments_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StudentAssignmentsResponseModel _$StudentAssignmentsResponseModelFromJson(
  Map<String, dynamic> json,
) => StudentAssignmentsResponseModel(
  subject: json['subject'] == null
      ? null
      : SubjectModel.fromJson(json['subject'] as Map<String, dynamic>),
  assignments: (json['assignments'] as List<dynamic>?)
      ?.map((e) => HomeworkItemModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$StudentAssignmentsResponseModelToJson(
  StudentAssignmentsResponseModel instance,
) => <String, dynamic>{
  'subject': instance.subject?.toJson(),
  'assignments': instance.assignments?.map((e) => e.toJson()).toList(),
};
