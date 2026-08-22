import 'package:freezed_annotation/freezed_annotation.dart';

part 'complete_account_model.g.dart';

@JsonSerializable(includeIfNull: false)
class CompleteAccountModel {

  String? govId;
  String? dirId;
  String? schoolId;
  String? newSchoolName;

  CompleteAccountModel({required this.govId,required this.dirId,required this.schoolId,required this.newSchoolName});

  Map<String, dynamic> toJson() => _$CompleteAccountModelToJson(this);

  factory CompleteAccountModel.fromJson(Map<String, dynamic> json) =>
      _$CompleteAccountModelFromJson(json);
}
