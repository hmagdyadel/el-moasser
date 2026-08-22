// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'complete_account_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CompleteAccountModel _$CompleteAccountModelFromJson(
  Map<String, dynamic> json,
) => CompleteAccountModel(
  govId: json['govId'] as String?,
  dirId: json['dirId'] as String?,
  schoolId: json['schoolId'] as String?,
  newSchoolName: json['newSchoolName'] as String?,
);

Map<String, dynamic> _$CompleteAccountModelToJson(
  CompleteAccountModel instance,
) => <String, dynamic>{
  'govId': ?instance.govId,
  'dirId': ?instance.dirId,
  'schoolId': ?instance.schoolId,
  'newSchoolName': ?instance.newSchoolName,
};
