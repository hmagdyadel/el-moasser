// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'weekly_competition_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WeeklyCompetitionResponse _$WeeklyCompetitionResponseFromJson(
  Map<String, dynamic> json,
) => WeeklyCompetitionResponse(
  weekName: json['weekName'] as String?,
  weekNumber: (json['weekNumber'] as num?)?.toInt(),
  nextWeekStartDate: json['nextWeekStartDate'] as String?,
  remainingEndTime: json['remainingEndTime'] as String?,
  earnedPoints: (json['earnedPoints'] as num?)?.toInt(),
  endDate: json['endDate'] as String?,
  competitionSections: (json['sections'] as List<dynamic>?)
      ?.map((e) => CompetitionSectionModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  startDate: json['startDate'] as String?,
  totalPoints: (json['totalPoints'] as num?)?.toInt(),
  totalGifts: (json['totalGifts'] as num?)?.toInt(),
  totalHints: (json['totalHints'] as num?)?.toInt(),
);

Map<String, dynamic> _$WeeklyCompetitionResponseToJson(
  WeeklyCompetitionResponse instance,
) => <String, dynamic>{
  'weekName': instance.weekName,
  'weekNumber': instance.weekNumber,
  'startDate': instance.startDate,
  'endDate': instance.endDate,
  'nextWeekStartDate': instance.nextWeekStartDate,
  'remainingEndTime': instance.remainingEndTime,
  'totalPoints': instance.totalPoints,
  'totalGifts': instance.totalGifts,
  'totalHints': instance.totalHints,
  'earnedPoints': instance.earnedPoints,
  'sections': instance.competitionSections,
};

CompetitionSectionModel _$CompetitionSectionModelFromJson(
  Map<String, dynamic> json,
) => CompetitionSectionModel(
  name: json['name'] as String?,
  id: json['id'] as String?,
  hasSubjectGift: json['hasSubjectGift'] as bool?,
  missions: (json['missions'] as List<dynamic>?)
      ?.map((e) => MissionModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  numberOfHints: (json['numberOfHints'] as num?)?.toInt(),
  numberOfPoints: (json['numberOfPoints'] as num?)?.toInt(),
  status: $enumDecodeNullable(_$MissionStateEnumMap, json['status']),
  type: json['type'] as String?,
);

Map<String, dynamic> _$CompetitionSectionModelToJson(
  CompetitionSectionModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'type': instance.type,
  'status': _$MissionStateEnumMap[instance.status],
  'numberOfPoints': instance.numberOfPoints,
  'hasSubjectGift': instance.hasSubjectGift,
  'numberOfHints': instance.numberOfHints,
  'missions': instance.missions,
};

const _$MissionStateEnumMap = {
  MissionState.redeemed: 'Redeemed',
  MissionState.completed: 'Completed',
  MissionState.current: 'Current',
  MissionState.coming: 'Coming',
};

MissionModel _$MissionModelFromJson(Map<String, dynamic> json) => MissionModel(
  amountOfLoSolving: (json['amountOfLoSolving'] as num?)?.toInt(),
  description: json['description'] as String?,
  weeklyMissionId: json['weeklyMissionId'] as String?,
  currentSolvingCount: (json['currentSolvingCount'] as num?)?.toInt(),
  id: json['id'] as String?,
  loType: json['loType'] as String?,
  name: json['name'] as String?,
  numberOfHours: (json['numberOfHours'] as num?)?.toInt(),
  prizeType: json['prizeType'] as String?,
  valuePrize: (json['valuePrize'] as num?)?.toInt(),
);

Map<String, dynamic> _$MissionModelToJson(MissionModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'weeklyMissionId': instance.weeklyMissionId,
      'description': instance.description,
      'amountOfLoSolving': instance.amountOfLoSolving,
      'currentSolvingCount': instance.currentSolvingCount,
      'loType': instance.loType,
      'prizeType': instance.prizeType,
      'valuePrize': instance.valuePrize,
      'numberOfHours': instance.numberOfHours,
    };
