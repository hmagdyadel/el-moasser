// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'exams_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ExamsResponse _$ExamsResponseFromJson(Map<String, dynamic> json) =>
    ExamsResponse(
      items: (json['items'] as List<dynamic>?)
          ?.map((e) => ExamModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      pageNumber: (json['pageNumber'] as num?)?.toInt(),
      pageSize: (json['pageSize'] as num?)?.toInt(),
      totalCount: (json['totalCount'] as num?)?.toInt(),
    );

Map<String, dynamic> _$ExamsResponseToJson(ExamsResponse instance) =>
    <String, dynamic>{
      'items': instance.items,
      'pageNumber': instance.pageNumber,
      'pageSize': instance.pageSize,
      'totalCount': instance.totalCount,
    };

ExamModel _$ExamModelFromJson(Map<String, dynamic> json) => ExamModel(
  id: json['id'] as String?,
  courseQuizId: json['courseQuizId'] as String?,
  isRandomize: json['isRandomize'] as bool?,
  description: json['description'] as String?,
  name: json['name'] as String?,
  courseName: json['courseName'] as String?,
  subjectName: json['subjectName'] as String?,
  gradeName: json['gradeName'] as String?,
  termName: json['termName'] as String?,
  createdAt: json['createdAt'] as String?,
  isArchived: json['isArchived'] as bool?,
  questionCount: (json['questionCount'] as num?)?.toInt(),
  dueDate: json['dueDate'] == null
      ? null
      : DateTime.parse(json['dueDate'] as String),
  startDate: json['startDate'] == null
      ? null
      : DateTime.parse(json['startDate'] as String),
  status: json['status'] as String?,
  totalStudents: (json['totalStudents'] as num?)?.toInt(),
  solvedStudents: (json['solvedCount'] as num?)?.toInt(),
  isDraft: json['isDraft'] as bool?,
  numberOfDays: (json['numberOfDays'] as num?)?.toInt(),
  studentAvatars:
      (ExamModel._readStudentAvatars(json, 'studentAvatars') as List<dynamic>?)
          ?.map((e) => SubscriberModel.fromJson(e as Map<String, dynamic>))
          .toList(),
  creatorName: json['creatorName'] as String?,
  creatorProfileImage: json['creatorProfileImage'] as String?,
  creatorGender: json['creatorGender'] as String?,
  distributorName: json['distributorName'] as String?,
  distributorProfileImage: json['distributorProfileImage'] as String?,
  distributorGender: json['distributorGender'] as String?,
  isDistributedByOwner: json['isDistributedByOwner'] as bool?,
);

Map<String, dynamic> _$ExamModelToJson(ExamModel instance) => <String, dynamic>{
  'id': instance.id,
  'courseQuizId': instance.courseQuizId,
  'name': instance.name,
  'courseName': instance.courseName,
  'subjectName': instance.subjectName,
  'gradeName': instance.gradeName,
  'termName': instance.termName,
  'description': instance.description,
  'isRandomize': instance.isRandomize,
  'isArchived': instance.isArchived,
  'questionCount': instance.questionCount,
  'startDate': instance.startDate?.toIso8601String(),
  'dueDate': instance.dueDate?.toIso8601String(),
  'status': instance.status,
  'createdAt': instance.createdAt,
  'totalStudents': instance.totalStudents,
  'solvedCount': instance.solvedStudents,
  'isDraft': instance.isDraft,
  'numberOfDays': instance.numberOfDays,
  'creatorName': instance.creatorName,
  'creatorProfileImage': instance.creatorProfileImage,
  'creatorGender': instance.creatorGender,
  'distributorName': instance.distributorName,
  'distributorProfileImage': instance.distributorProfileImage,
  'distributorGender': instance.distributorGender,
  'isDistributedByOwner': instance.isDistributedByOwner,
  'studentAvatars': instance.studentAvatars,
};
