import 'package:json_annotation/json_annotation.dart';

import '../../../../core/models/name_model.dart';

part 'system_response.g.dart';

@JsonSerializable()
class SystemsModel {
  String? id;
  String? code;
  Name? descriptions;

  String? parentId;
  @JsonKey(name: "metadata")
  MetaDataModel? metaData;

  SystemsModel({this.id, this.code, this.descriptions,this.metaData});

  factory SystemsModel.fromJson(Map<String, dynamic> json) =>
      _$SystemsModelFromJson(json);

  Map<String, dynamic> toJson() => _$SystemsModelToJson(this);
}


@JsonSerializable()
class MetaDataModel{
  @JsonKey(name: "divisions")
  List<String>? divisionsList;
  MetaDataModel({this.divisionsList,});
  factory MetaDataModel.fromJson(Map<String, dynamic> json) =>
      _$MetaDataModelFromJson(json);
  Map<String, dynamic> toJson() => _$MetaDataModelToJson(this);
}



