import 'package:json_annotation/json_annotation.dart';
import '../../../../core/models/name_model.dart';
part 'schools_response.g.dart';
@JsonSerializable()
class SchoolsModel{
  String? id;
  String? code;
  Name? descriptions;
  String? parentId;
//  SchoolsModelMetaData? metadata;

  SchoolsModel({this.id, this.code,this.descriptions,this.parentId,/*this.metadata*/});

  factory SchoolsModel.fromJson(Map<String, dynamic> json) =>_$SchoolsModelFromJson(json);

  Map<String, dynamic> toJson() =>_$SchoolsModelToJson(this);
}

