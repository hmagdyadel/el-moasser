import 'package:json_annotation/json_annotation.dart';
import '../../../../core/models/name_model.dart';
part 'directorates_response.g.dart';
@JsonSerializable()
class DirectoratesModel{
  String? id;
  String? code;
  Name? descriptions;
  String? parentId;
//  DirectoratesModelMetaData? metadata;

  DirectoratesModel({this.id, this.code,this.descriptions,this.parentId,/*this.metadata*/});

  factory DirectoratesModel.fromJson(Map<String, dynamic> json) =>_$DirectoratesModelFromJson(json);

  Map<String, dynamic> toJson() =>_$DirectoratesModelToJson(this);
}

