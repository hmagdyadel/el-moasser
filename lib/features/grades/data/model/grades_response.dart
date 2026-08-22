import 'package:json_annotation/json_annotation.dart';

import '../../../../core/models/name_model.dart';

part 'grades_response.g.dart';

@JsonSerializable()
class GradesModel {
  String? id;
  String? code;
  Name? descriptions;

  String? parentId;
  @JsonKey(name: "metadata")
  MetaDataModel? metaData;

  GradesModel({this.id, this.code, this.descriptions,this.metaData});

  factory GradesModel.fromJson(Map<String, dynamic> json) =>
      _$GradesModelFromJson(json);

  Map<String, dynamic> toJson() => _$GradesModelToJson(this);
}


@JsonSerializable()
class MetaDataModel{
  @JsonKey(name: "systems")
  List<String>? systemList;
  MetaDataModel({this.systemList,});
  factory MetaDataModel.fromJson(Map<String, dynamic> json) =>
      _$MetaDataModelFromJson(json);
  Map<String, dynamic> toJson() => _$MetaDataModelToJson(this);
}



