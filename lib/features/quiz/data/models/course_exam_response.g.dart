// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'course_exam_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CourseExamResponse _$CourseExamResponseFromJson(Map<String, dynamic> json) =>
    CourseExamResponse(
      totalCount: (json['totalCount'] as num?)?.toInt(),
      quizzes: (json['items'] as List<dynamic>?)
          ?.map((e) => CourseQuizModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$CourseExamResponseToJson(CourseExamResponse instance) =>
    <String, dynamic>{
      'totalCount': instance.totalCount,
      'items': instance.quizzes,
    };

CourseQuizModel _$CourseQuizModelFromJson(Map<String, dynamic> json) =>
    CourseQuizModel(
      dueDate: json['dueDate'] == null
          ? null
          : DateTime.parse(json['dueDate'] as String),
      startDate: json['startDate'] == null
          ? null
          : DateTime.parse(json['startDate'] as String),
      courseQuizId: json['courseQuizId'] as String?,
      description: json['description'] as String?,
      daysRemaining: (json['daysRemaining'] as num?)?.toInt(),
      hoursRemaining: (json['hoursRemaining'] as num?)?.toInt(),
      isDirectSend: json['isDirectSend'] as bool?,
      isSubmitted: json['isSubmitted'] as bool?,
      maxScore: (json['maxScore'] as num?)?.toDouble(),
      numberOfDays: (json['numberOfDays'] as num?)?.toInt(),
      quizId: json['quizId'] as String?,
      quizName: json['quizName'] as String?,
      score: (json['score'] as num?)?.toDouble(),
      scorePercent: (json['scorePercent'] as num?)?.toDouble(),
      studentQuizId: json['studentQuizId'] as String?,
      submittedAt: json['submittedAt'] == null
          ? null
          : DateTime.parse(json['submittedAt'] as String),
      trackerStatus: json['trackerStatus'] as String?,
    )..totalDuration = (json['totalDuration'] as num?)?.toInt();

Map<String, dynamic> _$CourseQuizModelToJson(CourseQuizModel instance) =>
    <String, dynamic>{
      'courseQuizId': instance.courseQuizId,
      'studentQuizId': instance.studentQuizId,
      'description': instance.description,
      'totalDuration': instance.totalDuration,
      'quizId': instance.quizId,
      'quizName': instance.quizName,
      'startDate': instance.startDate?.toIso8601String(),
      'dueDate': instance.dueDate?.toIso8601String(),
      'submittedAt': instance.submittedAt?.toIso8601String(),
      'numberOfDays': instance.numberOfDays,
      'hoursRemaining': instance.hoursRemaining,
      'daysRemaining': instance.daysRemaining,
      'isDirectSend': instance.isDirectSend,
      'isSubmitted': instance.isSubmitted,
      'trackerStatus': instance.trackerStatus,
      'scorePercent': instance.scorePercent,
      'score': instance.score,
      'maxScore': instance.maxScore,
    };
