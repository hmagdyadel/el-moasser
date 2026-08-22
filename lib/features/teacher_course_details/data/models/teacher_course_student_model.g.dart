// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'teacher_course_student_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TeacherCourseStudentsResponse _$TeacherCourseStudentsResponseFromJson(
  Map<String, dynamic> json,
) => TeacherCourseStudentsResponse(
  totalStudents: (json['totalStudents'] as num?)?.toInt(),
  students: (json['students'] as List<dynamic>?)
      ?.map(
        (e) => TeacherCourseStudentModel.fromJson(e as Map<String, dynamic>),
      )
      .toList(),
);

Map<String, dynamic> _$TeacherCourseStudentsResponseToJson(
  TeacherCourseStudentsResponse instance,
) => <String, dynamic>{
  'totalStudents': instance.totalStudents,
  'students': instance.students,
};

TeacherCourseStudentModel _$TeacherCourseStudentModelFromJson(
  Map<String, dynamic> json,
) => TeacherCourseStudentModel(
  studentId: json['studentId'] as String?,
  name: json['name'] as String?,
  profileImage: json['profileImage'] as String?,
  gender: json['gender'] as String?,
  assignmentsInteracted: (json['assignmentsInteracted'] as num?)?.toInt(),
  totalActiveAssignments: (json['totalActiveAssignments'] as num?)?.toInt(),
  assignmentInteractionPct: json['assignmentInteractionPct'] as num?,
  quizzesInteracted: (json['quizzesInteracted'] as num?)?.toInt(),
  totalActiveQuizzes: (json['totalActiveQuizzes'] as num?)?.toInt(),
  quizInteractionPct: json['quizInteractionPct'] as num?,
  quizTotalScore: json['quizTotalScore'] as num?,
  quizTotalMaxScore: json['quizTotalMaxScore'] as num?,
  quizScorePct: json['quizScorePct'] as num?,
  overallInteractionPct: json['overallInteractionPct'] as num?,
);

Map<String, dynamic> _$TeacherCourseStudentModelToJson(
  TeacherCourseStudentModel instance,
) => <String, dynamic>{
  'studentId': instance.studentId,
  'name': instance.name,
  'profileImage': instance.profileImage,
  'gender': instance.gender,
  'assignmentsInteracted': instance.assignmentsInteracted,
  'totalActiveAssignments': instance.totalActiveAssignments,
  'assignmentInteractionPct': instance.assignmentInteractionPct,
  'quizzesInteracted': instance.quizzesInteracted,
  'totalActiveQuizzes': instance.totalActiveQuizzes,
  'quizInteractionPct': instance.quizInteractionPct,
  'quizTotalScore': instance.quizTotalScore,
  'quizTotalMaxScore': instance.quizTotalMaxScore,
  'quizScorePct': instance.quizScorePct,
  'overallInteractionPct': instance.overallInteractionPct,
};
