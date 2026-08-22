import 'package:json_annotation/json_annotation.dart';
import '../../../../core/models/name_model.dart';
part 'governorates_response.g.dart';
@JsonSerializable()
class GovernoratesModel{
  String? id;
  String? code;
  Name? descriptions;
  String? parentId;
//  GovernoratesModelMetaData? metadata;

  GovernoratesModel({this.id, this.code,this.descriptions,this.parentId,/*this.metadata*/});

  factory GovernoratesModel.fromJson(Map<String, dynamic> json) =>_$GovernoratesModelFromJson(json);

  Map<String, dynamic> toJson() =>_$GovernoratesModelToJson(this);
}


