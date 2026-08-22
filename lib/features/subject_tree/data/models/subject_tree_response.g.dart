// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subject_tree_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SubjectsTreeData _$SubjectsTreeDataFromJson(Map<String, dynamic> json) =>
    SubjectsTreeData(
      id: json['id'] as String?,
      isCompleted: json['isCompleted'] as bool?,
      name: json['name'] as String?,
      parentId: json['parentId'] as String?,
      children: (json['children'] as List<dynamic>?)
          ?.map((e) => SubjectsTreeData.fromJson(e as Map<String, dynamic>))
          .toList(),
      maxDegree: (json['maxDegree'] as num?)?.toInt(),
      label: json['label'] as String?,
      number: json['number'] as String?,
      learningObjects: (json['learningObjects'] as List<dynamic>?)
          ?.map((e) => LearningObjectModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      studentDegree: (json['minDegree'] as num?)?.toInt(),
      accessLevel: (json['accessLevel'] as num?)?.toInt(),
      arrange: (json['arrange'] as num?)?.toInt(),
      subjectCode: json['subjectCode'] as String?,
      index: (json['index'] as num?)?.toInt(),
      totalMaxDegree: (json['totalMaxDegree'] as num?)?.toInt(),
      totalUserDegree: (json['totalUserDegree'] as num?)?.toInt(),
      hasLearningObjects: json['hasLearningObjects'] as bool?,
    );

Map<String, dynamic> _$SubjectsTreeDataToJson(SubjectsTreeData instance) =>
    <String, dynamic>{
      'id': instance.id,
      'parentId': instance.parentId,
      'name': instance.name,
      'subjectCode': instance.subjectCode,
      'accessLevel': instance.accessLevel,
      'arrange': instance.arrange,
      'minDegree': instance.studentDegree,
      'maxDegree': instance.maxDegree,
      'totalMaxDegree': instance.totalMaxDegree,
      'totalUserDegree': instance.totalUserDegree,
      'index': instance.index,
      'label': instance.label,
      'number': instance.number,
      'children': instance.children,
      'isCompleted': instance.isCompleted,
      'hasLearningObjects': instance.hasLearningObjects,
      'learningObjects': instance.learningObjects,
    };
