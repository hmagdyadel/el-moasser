// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'course_ranking_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CourseRankingStudent _$CourseRankingStudentFromJson(
  Map<String, dynamic> json,
) => CourseRankingStudent(
  rank: (json['rank'] as num?)?.toInt(),
  id: json['id'] as String?,
  name: json['name'] as String?,
  profileImage: json['profileImage'] as String?,
  gender: json['gender'] as String?,
  score: (json['totalScore'] as num?)?.toInt(),
  totalScore: (json['maxScore'] as num?)?.toInt(),
);

Map<String, dynamic> _$CourseRankingStudentToJson(
  CourseRankingStudent instance,
) => <String, dynamic>{
  'rank': instance.rank,
  'id': instance.id,
  'name': instance.name,
  'profileImage': instance.profileImage,
  'gender': instance.gender,
  'totalScore': instance.score,
  'maxScore': instance.totalScore,
};

CourseRankingResponse _$CourseRankingResponseFromJson(
  Map<String, dynamic> json,
) => CourseRankingResponse(
  students: (json['users'] as List<dynamic>?)
      ?.map((e) => CourseRankingStudent.fromJson(e as Map<String, dynamic>))
      .toList(),
  myRank: (json['myRank'] as num?)?.toInt(),
  myTotalScore: (json['myTotalScore'] as num?)?.toInt(),
  myMaxScore: (json['myMaxScore'] as num?)?.toInt(),
  myPercentage: json['myPercentage'] as num?,
  filter: json['filter'] as String?,
);

Map<String, dynamic> _$CourseRankingResponseToJson(
  CourseRankingResponse instance,
) => <String, dynamic>{
  'users': instance.students,
  'myRank': instance.myRank,
  'myTotalScore': instance.myTotalScore,
  'myMaxScore': instance.myMaxScore,
  'myPercentage': instance.myPercentage,
  'filter': instance.filter,
};
