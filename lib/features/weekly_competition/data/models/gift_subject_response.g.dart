// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gift_subject_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GiftSubjectResponse _$GiftSubjectResponseFromJson(Map<String, dynamic> json) =>
    GiftSubjectResponse(
      points: (json['points'] as num?)?.toInt(),
      subjects: (json['subjects'] as List<dynamic>?)
          ?.map((e) => SubjectModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      numberOfHours: (json['numberOfHours'] as num?)?.toInt(),
    );

Map<String, dynamic> _$GiftSubjectResponseToJson(
  GiftSubjectResponse instance,
) => <String, dynamic>{
  'points': instance.points,
  'numberOfHours': instance.numberOfHours,
  'subjects': instance.subjects,
};
