import 'package:json_annotation/json_annotation.dart';

import '../../../../core/models/name_model.dart';

part 'divisions_response.g.dart';

@JsonSerializable()
class DivisionsModel {
  String? id;
  String? code;
  Name? descriptions;

  String? parentId;
  @JsonKey(name: "metadata")
  MetaDataModel? metaData;

  DivisionsModel({this.id, this.code, this.descriptions,this.metaData});

  factory DivisionsModel.fromJson(Map<String, dynamic> json) =>
      _$DivisionsModelFromJson(json);

  Map<String, dynamic> toJson() => _$DivisionsModelToJson(this);
}


@JsonSerializable()
class MetaDataModel{
  @JsonKey(name: "applicableStages")
  List<String>? stagesList;
  String? system;


  MetaDataModel({this.stagesList,this.system});
  factory MetaDataModel.fromJson(Map<String, dynamic> json) =>
      _$MetaDataModelFromJson(json);
  Map<String, dynamic> toJson() => _$MetaDataModelToJson(this);
}



