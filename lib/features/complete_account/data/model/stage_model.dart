import 'package:json_annotation/json_annotation.dart';
import '../../../../core/models/name_model.dart';

part 'stage_model.g.dart';

@JsonSerializable()
class StageModel {
  String? id;
  String? code;
  Name? descriptions;

  StageModel({this.id, this.code, this.descriptions});

  factory StageModel.fromJson(Map<String, dynamic> json) =>
      _$StageModelFromJson(json);

  Map<String, dynamic> toJson() => _$StageModelToJson(this);
}
