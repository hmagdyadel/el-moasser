import 'package:json_annotation/json_annotation.dart';
import '../../../../core/models/name_model.dart';

part 'teacher_track_model.g.dart';

@JsonSerializable()
class TeacherTrackModel {
  String? id;
  String? name;

  TeacherTrackModel({this.id, this.name});

  factory TeacherTrackModel.fromJson(Map<String, dynamic> json) =>
      _$TeacherTrackModelFromJson(json);

  Map<String, dynamic> toJson() => _$TeacherTrackModelToJson(this);

  Name? get descriptions {
    if (name == null) return null;
    return Name(ar: name, en: name);
  }
}
