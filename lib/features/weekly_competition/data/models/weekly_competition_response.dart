import 'missions_enum.dart';
import 'package:json_annotation/json_annotation.dart';

part 'weekly_competition_response.g.dart';

@JsonSerializable()
class WeeklyCompetitionResponse {
  String? weekName;
  int? weekNumber;
  String? startDate;
  String? endDate;
  String? nextWeekStartDate;
  String? remainingEndTime;
  int? totalPoints;
  int? totalGifts;
  int? totalHints;
  int? earnedPoints;
  @JsonKey(name: "sections")
  List<CompetitionSectionModel>?competitionSections;

  WeeklyCompetitionResponse({this.weekName, this.weekNumber,this.nextWeekStartDate,this.remainingEndTime,this.earnedPoints, this.endDate,this.competitionSections,this.startDate,  this.totalPoints,this.totalGifts,this.totalHints});

  factory WeeklyCompetitionResponse.fromJson(Map<String, dynamic> json) =>
      _$WeeklyCompetitionResponseFromJson(json);

  Map<String, dynamic> toJson() => _$WeeklyCompetitionResponseToJson(this);
}
@JsonSerializable()
class CompetitionSectionModel{
  String? id;
  String? name;
  String? type;
  MissionState? status;
  int? numberOfPoints;
  bool? hasSubjectGift;
//  int? numberOfGifts;
  int? numberOfHints;
  List<MissionModel>?missions;
  CompetitionSectionModel({this.name,this.id,this.hasSubjectGift,this.missions/*this.numberOfGifts*/,this.numberOfHints,this.numberOfPoints,this.status,this.type});
  factory CompetitionSectionModel.fromJson(Map<String, dynamic> json) =>
      _$CompetitionSectionModelFromJson(json);

  Map<String, dynamic> toJson() => _$CompetitionSectionModelToJson(this);
}

@JsonSerializable()
class MissionModel{
  String? id;
  String? name;
  String? weeklyMissionId;
  String? description;
  int? amountOfLoSolving;
  int? currentSolvingCount;
  String? loType;
  String? prizeType;
  int? valuePrize;
  int? numberOfHours;
  MissionModel({
    this.amountOfLoSolving,this.description,this.weeklyMissionId,this.currentSolvingCount,this.id,this.loType,this.name,this.numberOfHours,this.prizeType,this.valuePrize
});
  factory MissionModel.fromJson(Map<String, dynamic> json) =>
      _$MissionModelFromJson(json);

  Map<String, dynamic> toJson() => _$MissionModelToJson(this);
}