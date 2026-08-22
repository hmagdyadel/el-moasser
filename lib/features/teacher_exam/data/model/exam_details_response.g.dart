// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'exam_details_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ExamDetailsModel _$ExamDetailsModelFromJson(Map<String, dynamic> json) =>
    ExamDetailsModel(
      id: json['id'] as String?,
      name: json['name'] as String?,
      description: json['description'] as String?,
      isRandomize: json['isRandomize'] as bool?,
      isArchived: json['isArchived'] as bool?,
      questionCount: (json['questionCount'] as num?)?.toInt(),
      totalDuration: (json['totalDuration'] as num?)?.toInt(),
      createdAt: json['createdAt'] as String?,
      courseQuizId: json['courseQuizId'] as String?,
      startDate: json['startDate'] == null
          ? null
          : DateTime.parse(json['startDate'] as String),
      numberOfDays: (json['numberOfDays'] as num?)?.toInt(),
      dueDate: json['dueDate'] == null
          ? null
          : DateTime.parse(json['dueDate'] as String),
      isDraftDistribution: json['isDraftDistribution'] as bool?,
      status: json['status'] as String?,
      totalStudents: (json['totalStudents'] as num?)?.toInt(),
      solvedCount: (json['solvedCount'] as num?)?.toInt(),
      courseName: json['courseName'] as String?,
      subjectName: json['subjectName'] as String?,
      gradeName: json['gradeName'] as String?,
      termName: json['termName'] as String?,
      questions: (json['questions'] as List<dynamic>?)
          ?.map((e) => ExamDetailQuestion.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ExamDetailsModelToJson(ExamDetailsModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'isRandomize': instance.isRandomize,
      'isArchived': instance.isArchived,
      'questionCount': instance.questionCount,
      'totalDuration': instance.totalDuration,
      'createdAt': instance.createdAt,
      'courseQuizId': instance.courseQuizId,
      'startDate': instance.startDate?.toIso8601String(),
      'numberOfDays': instance.numberOfDays,
      'dueDate': instance.dueDate?.toIso8601String(),
      'isDraftDistribution': instance.isDraftDistribution,
      'status': instance.status,
      'totalStudents': instance.totalStudents,
      'solvedCount': instance.solvedCount,
      'courseName': instance.courseName,
      'subjectName': instance.subjectName,
      'gradeName': instance.gradeName,
      'termName': instance.termName,
      'questions': instance.questions,
    };

ExamDetailQuestion _$ExamDetailQuestionFromJson(Map<String, dynamic> json) =>
    ExamDetailQuestion(
      questionId: json['questionId'] as String?,
      sortOrder: (json['sortOrder'] as num?)?.toInt(),
      question: json['question'] == null
          ? null
          : ExamQuestion.fromJson(json['question'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ExamDetailQuestionToJson(ExamDetailQuestion instance) =>
    <String, dynamic>{
      'questionId': instance.questionId,
      'sortOrder': instance.sortOrder,
      'question': instance.question,
    };

ExamQuestion _$ExamQuestionFromJson(Map<String, dynamic> json) => ExamQuestion(
  id: json['id'] as String?,
  head: json['head'] as String?,
  body: json['body'] as String?,
  answerHint: json['answerHint'] as String?,
  keywords: json['keywords'] as String?,
  duration: (json['duration'] as num?)?.toInt(),
  level: (json['level'] as num?)?.toInt(),
  questionTypeId: json['questionTypeId'] as String?,
  questionTypeName: json['questionTypeName'] as String?,
  questionTypeCode: json['questionTypeCode'] as String?,
  sourceContentQuestionId: json['sourceContentQuestionId'] as String?,
  createdAt: json['createdAt'] as String?,
  answers: (json['answers'] as List<dynamic>?)
      ?.map((e) => ExamAnswer.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$ExamQuestionToJson(ExamQuestion instance) =>
    <String, dynamic>{
      'id': instance.id,
      'head': instance.head,
      'body': instance.body,
      'answerHint': instance.answerHint,
      'keywords': instance.keywords,
      'duration': instance.duration,
      'level': instance.level,
      'questionTypeId': instance.questionTypeId,
      'questionTypeName': instance.questionTypeName,
      'questionTypeCode': instance.questionTypeCode,
      'sourceContentQuestionId': instance.sourceContentQuestionId,
      'createdAt': instance.createdAt,
      'answers': instance.answers,
    };

ExamAnswer _$ExamAnswerFromJson(Map<String, dynamic> json) => ExamAnswer(
  id: json['id'] as String?,
  body: json['body'] as String?,
  isCorrect: json['isCorrect'] as bool?,
  sortOrder: (json['sortOrder'] as num?)?.toInt(),
);

Map<String, dynamic> _$ExamAnswerToJson(ExamAnswer instance) =>
    <String, dynamic>{
      'id': instance.id,
      'body': instance.body,
      'isCorrect': instance.isCorrect,
      'sortOrder': instance.sortOrder,
    };
