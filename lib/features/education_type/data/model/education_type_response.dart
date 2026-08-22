  import 'package:json_annotation/json_annotation.dart';

  import '../../../../../core/models/name_model.dart';
  part 'education_type_response.g.dart';
  @JsonSerializable()
  class EductionTypeModel {
    String? id;
    String? code;
    Name? descriptions;
    String?parentId;

    EductionTypeModel({this.id, this.code,this.descriptions});

    factory EductionTypeModel.fromJson(Map<String, dynamic> json)  =>_$EductionTypeModelFromJson(json);

    Map<String, dynamic> toJson()  =>_$EductionTypeModelToJson(this);
  }

