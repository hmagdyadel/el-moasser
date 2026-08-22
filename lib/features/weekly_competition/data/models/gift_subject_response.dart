import '../../../subjects/data/model/subject_list_response.dart';
import 'package:json_annotation/json_annotation.dart';

part 'gift_subject_response.g.dart';

@JsonSerializable()
class GiftSubjectResponse {
  int? points;
  int? numberOfHours;
  List<SubjectModel>?subjects;


  GiftSubjectResponse({this.points, this.subjects,this.numberOfHours});

  factory GiftSubjectResponse.fromJson(Map<String, dynamic> json) =>
      _$GiftSubjectResponseFromJson(json);

  Map<String, dynamic> toJson() => _$GiftSubjectResponseToJson(this);
}