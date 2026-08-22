import 'package:json_annotation/json_annotation.dart';
import '../../../../core/models/name_model.dart';

part 'user_location_models.g.dart';

@JsonSerializable()
class UserGovernoateModel {
  String? id;
  String? code;
  Name? descriptions;

  UserGovernoateModel({this.id, this.code, this.descriptions});

  factory UserGovernoateModel.fromJson(Map<String, dynamic> json) =>
      _$UserGovernoateModelFromJson(json);

  Map<String, dynamic> toJson() => _$UserGovernoateModelToJson(this);
}

@JsonSerializable()
class UserDirectorateModel {
  String? id;
  String? code;
  Name? descriptions;

  UserDirectorateModel({this.id, this.code, this.descriptions});

  factory UserDirectorateModel.fromJson(Map<String, dynamic> json) =>
      _$UserDirectorateModelFromJson(json);

  Map<String, dynamic> toJson() => _$UserDirectorateModelToJson(this);
}

@JsonSerializable()
class UserSchoolModel {
  String? id;
  String? code;
  Name? descriptions;
  String ?schoolName; //only user foe new school name

  UserSchoolModel({this.id, this.code, this.descriptions,this.schoolName});

  factory UserSchoolModel.fromJson(Map<String, dynamic> json) =>
      _$UserSchoolModelFromJson(json);

  Map<String, dynamic> toJson() => _$UserSchoolModelToJson(this);
}