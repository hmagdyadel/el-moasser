// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quiz_tracker_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

QuizTrackerResponse _$QuizTrackerResponseFromJson(Map<String, dynamic> json) =>
    QuizTrackerResponse(
      quizId: json['quizId'] as String?,
      quizName: json['quizName'] as String?,
      totalQuestions: (json['totalQuestions'] as num?)?.toInt(),
      courseName: json['courseName'] as String?,
      subjectName: json['subjectName'] as String?,
      gradeName: json['gradeName'] as String?,
      students: (json['students'] as List<dynamic>?)
          ?.map((e) => QuizTrackerItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$QuizTrackerResponseToJson(
  QuizTrackerResponse instance,
) => <String, dynamic>{
  'quizId': instance.quizId,
  'quizName': instance.quizName,
  'totalQuestions': instance.totalQuestions,
  'courseName': instance.courseName,
  'subjectName': instance.subjectName,
  'gradeName': instance.gradeName,
  'students': instance.students,
};

QuizTrackerItem _$QuizTrackerItemFromJson(Map<String, dynamic> json) =>
    QuizTrackerItem(
      studentId: json['studentId'] as String?,
      studentName: json['studentName'] as String?,
      status: json['status'] as String?,
      actionDate: json['actionDate'] as String?,
      submissionId: json['submissionId'] as String?,
      scorePercentage: json['scorePercentage'] as num?,
      profileImage: json['profileImage'] as String?,
      gender: json['gender'] as String?,
    );

Map<String, dynamic> _$QuizTrackerItemToJson(QuizTrackerItem instance) =>
    <String, dynamic>{
      'studentId': instance.studentId,
      'studentName': instance.studentName,
      'status': instance.status,
      'actionDate': instance.actionDate,
      'submissionId': instance.submissionId,
      'scorePercentage': instance.scorePercentage,
      'profileImage': instance.profileImage,
      'gender': instance.gender,
    };
