import 'package:json_annotation/json_annotation.dart';

part 'gamification_model.g.dart';

@JsonSerializable(includeIfNull: false)
class GamificationModel {
  final StreaksModel streaks;
  final RankingsModel rankings;

  GamificationModel({
    required this.streaks,
    required this.rankings,
  });

  Map<String, dynamic> toJson() => _$GamificationModelToJson(this);

  factory GamificationModel.fromJson(Map<String, dynamic> json) =>
      _$GamificationModelFromJson(json);
}

@JsonSerializable(includeIfNull: false)
class StreaksModel {
  final List<StreakDayModel> days;
  final int currentDay;
  final String date;
  final int inARow;

  StreaksModel({
    required this.days,
    required this.currentDay,
    required this.date,
    required this.inARow,
  });

  Map<String, dynamic> toJson() => _$StreaksModelToJson(this);

  factory StreaksModel.fromJson(Map<String, dynamic> json) =>
      _$StreaksModelFromJson(json);
}

@JsonSerializable(includeIfNull: false)
class StreakDayModel {
  final String image;
  final int dayNumber;
  final String type;
  final int value;
  final String title;
  final String? url;
  final String date;
  final bool isTaken;

  StreakDayModel({
    required this.image,
    required this.dayNumber,
    required this.type,
    required this.value,
    required this.title,
    this.url,
    required this.date,
    required this.isTaken,
  });

  Map<String, dynamic> toJson() => _$StreakDayModelToJson(this);

  factory StreakDayModel.fromJson(Map<String, dynamic> json) =>
      _$StreakDayModelFromJson(json);
}

@JsonSerializable(includeIfNull: false)
class RankingsModel {
  final int myRank;
  final List<RankingUserModel> users;

  RankingsModel({
    required this.myRank,
    required this.users,
  });

  Map<String, dynamic> toJson() => _$RankingsModelToJson(this);

  factory RankingsModel.fromJson(Map<String, dynamic> json) =>
      _$RankingsModelFromJson(json);
}

@JsonSerializable(includeIfNull: false)
class RankingUserModel {
  final String id;
  final String name;
  final String? profileImage;
  final String? gender;
  final String gradeName;
  final int rank;
  final int totalDegree;

  RankingUserModel({
    required this.id,
    required this.name,
    this.profileImage,
    this.gender,
    required this.gradeName,
    required this.rank,
    required this.totalDegree,
  });

  Map<String, dynamic> toJson() => _$RankingUserModelToJson(this);

  factory RankingUserModel.fromJson(Map<String, dynamic> json) =>
      _$RankingUserModelFromJson(json);
}