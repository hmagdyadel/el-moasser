// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gamification_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GamificationModel _$GamificationModelFromJson(Map<String, dynamic> json) =>
    GamificationModel(
      streaks: StreaksModel.fromJson(json['streaks'] as Map<String, dynamic>),
      rankings: RankingsModel.fromJson(
        json['rankings'] as Map<String, dynamic>,
      ),
    );

Map<String, dynamic> _$GamificationModelToJson(GamificationModel instance) =>
    <String, dynamic>{
      'streaks': instance.streaks,
      'rankings': instance.rankings,
    };

StreaksModel _$StreaksModelFromJson(Map<String, dynamic> json) => StreaksModel(
  days: (json['days'] as List<dynamic>)
      .map((e) => StreakDayModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  currentDay: (json['currentDay'] as num).toInt(),
  date: json['date'] as String,
  inARow: (json['inARow'] as num).toInt(),
);

Map<String, dynamic> _$StreaksModelToJson(StreaksModel instance) =>
    <String, dynamic>{
      'days': instance.days,
      'currentDay': instance.currentDay,
      'date': instance.date,
      'inARow': instance.inARow,
    };

StreakDayModel _$StreakDayModelFromJson(Map<String, dynamic> json) =>
    StreakDayModel(
      image: json['image'] as String,
      dayNumber: (json['dayNumber'] as num).toInt(),
      type: json['type'] as String,
      value: (json['value'] as num).toInt(),
      title: json['title'] as String,
      url: json['url'] as String?,
      date: json['date'] as String,
      isTaken: json['isTaken'] as bool,
    );

Map<String, dynamic> _$StreakDayModelToJson(StreakDayModel instance) =>
    <String, dynamic>{
      'image': instance.image,
      'dayNumber': instance.dayNumber,
      'type': instance.type,
      'value': instance.value,
      'title': instance.title,
      'url': ?instance.url,
      'date': instance.date,
      'isTaken': instance.isTaken,
    };

RankingsModel _$RankingsModelFromJson(Map<String, dynamic> json) =>
    RankingsModel(
      myRank: (json['myRank'] as num).toInt(),
      users: (json['users'] as List<dynamic>)
          .map((e) => RankingUserModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$RankingsModelToJson(RankingsModel instance) =>
    <String, dynamic>{'myRank': instance.myRank, 'users': instance.users};

RankingUserModel _$RankingUserModelFromJson(Map<String, dynamic> json) =>
    RankingUserModel(
      id: json['id'] as String,
      name: json['name'] as String,
      profileImage: json['profileImage'] as String?,
      gender: json['gender'] as String?,
      gradeName: json['gradeName'] as String,
      rank: (json['rank'] as num).toInt(),
      totalDegree: (json['totalDegree'] as num).toInt(),
    );

Map<String, dynamic> _$RankingUserModelToJson(RankingUserModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'profileImage': ?instance.profileImage,
      'gender': ?instance.gender,
      'gradeName': instance.gradeName,
      'rank': instance.rank,
      'totalDegree': instance.totalDegree,
    };
