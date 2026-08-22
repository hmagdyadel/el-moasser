import 'dart:convert';
import 'package:el_moasser_app/core/models/name_model.dart';
import 'package:el_moasser_app/features/grades/data/model/grades_response.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../education_type/data/model/education_type_response.dart';
import '../../../profile/data/models/user_location_models.dart';

part 'login_response.g.dart';

@JsonSerializable()
class LoginDataModel {
  String accessToken;
  String refreshToken;

  @JsonKey(name: "user")
  UserDataModel userData;

  UserDataModel? childUserData;
  bool? actAsChild;

  LoginDataModel({
    required this.accessToken,
    required this.refreshToken,
    required this.userData,
    this.actAsChild,
    this.childUserData,
  });

  LoginDataModel copyWith({
    String? accessToken,
    String? refreshToken,
    UserDataModel? userData,
    UserDataModel? childUserData,
    bool? actAsChild,
  }) {
    return LoginDataModel(
      accessToken: accessToken ?? this.accessToken,
      refreshToken: refreshToken ?? this.refreshToken,
      userData: userData ?? this.userData,
      childUserData: childUserData ?? this.childUserData,
      actAsChild: actAsChild ?? this.actAsChild,
    );
  }

  Map<String, dynamic> toJson() => _$LoginDataModelToJson(this);

  factory LoginDataModel.fromJson(Map<String, dynamic> json) =>
      _$LoginDataModelFromJson(json);
}

@JsonSerializable()
class UserDataModel {
  String? id;
  String? identityUserId;
  String? gender;
  String? profileImage;
  String? userCode;
  String? referralCode;
  String? externalCode;
  String? dateOfBirth;
  int? points;
  String? govId;
  String? dirId;
  String? schoolId;
  String? stageId;
  String? gradeId;
  String? divisionId;
  String? secondarySystemId;
  String? educationTypeId;
  String? userType;
  String? email;
  bool? isBanned;
  String? phoneNumber;
  String? firstName;
  String? lastName;
  String? fullName;
  String? qrCodeUrl;
  bool? isProfileCompleted;
  int? profileCompletedFieldsCount;
  int? profileRemainingFieldsCount;

  GradesModel? grade;
  //for child only
  //String? gradeName;
  EductionTypeModel? educationType;
  UserGovernoateModel? governorate;
  UserDirectorateModel? directorate;
  UserSchoolModel? school;


  UserSchoolModel? newSchool;
  bool? isPhoneVerified;
  List<TeacherTrackStageModel>? teacherTrackStages;



  // for child
  bool? isDependent;
  String? lastActiveTime;
  int? totalInteractionDuration;
  bool? isPendingDeletion;
  String? deletionGracePeriodEndDate;


  UserDataModel({
    this.gender,
    this.newSchool,
    this.isDependent,
    this.lastActiveTime,
    this.totalInteractionDuration,
    this.profileImage,
    this.firstName,
    this.lastName,
    this.educationType,
    this.secondarySystemId,
    this.grade,
    //this.gradeName,
    this.id,
    this.points,
    this.isBanned,
    this.userCode,
    this.dateOfBirth,
    this.divisionId,
    this.dirId,
    this.educationTypeId,
    this.externalCode,
    this.govId,
    this.gradeId,
    this.identityUserId,
    this.schoolId,
    this.referralCode,
    this.stageId,
    this.userType,
    this.email,
    this.phoneNumber,
    this.fullName,
    this.qrCodeUrl,
    this.isProfileCompleted,
    this.profileCompletedFieldsCount,
    this.profileRemainingFieldsCount,
    this.governorate,
    this.directorate,
    this.school,
    this.isPhoneVerified,
    this.isPendingDeletion,
    this.deletionGracePeriodEndDate,
    this.teacherTrackStages,
  });

  factory UserDataModel.fromJson(Map<String, dynamic> json) =>
      _$UserDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$UserDataModelToJson(this);
  UserDataModel copyWith({
    String? id,
    String? identityUserId,
    String? gender,
    String? profileImage,
    String? userCode,
    String? referralCode,
    String? externalCode,
    String? dateOfBirth,
    int? points,
    String? govId,
    String? dirId,
    String? schoolId,
    String? stageId,
    String? gradeId,
    String? divisionId,
    String? secondarySystemId,
    String? educationTypeId,
    String? userType,
    String? email,
    bool? isBanned,
    String? phoneNumber,
    String? firstName,
    String? lastName,
    String? fullName,
    String? qrCodeUrl,
    bool? isProfileCompleted,
    int? profileCompletedFieldsCount,
    int? profileRemainingFieldsCount,
    GradesModel? grade,
    EductionTypeModel? educationType,
    UserGovernoateModel? governorate,
    UserDirectorateModel? directorate,
    UserSchoolModel? school,
    UserSchoolModel? newSchool,
    bool? isPhoneVerified,
    bool? isDependent,
    String? lastActiveTime,
    int? totalInteractionDuration,
    bool? isPendingDeletion,
    String? deletionGracePeriodEndDate,
    List<TeacherTrackStageModel>? teacherTrackStages,
  }) {
    return UserDataModel(
      id: id ?? this.id,
      identityUserId: identityUserId ?? this.identityUserId,
      gender: gender ?? this.gender,
      profileImage: profileImage ?? this.profileImage,
      userCode: userCode ?? this.userCode,
      referralCode: referralCode ?? this.referralCode,
      externalCode: externalCode ?? this.externalCode,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      points: points ?? this.points,
      govId: govId ?? this.govId,
      dirId: dirId ?? this.dirId,
      schoolId: schoolId ?? this.schoolId,
      stageId: stageId ?? this.stageId,
      gradeId: gradeId ?? this.gradeId,
      divisionId: divisionId ?? this.divisionId,
      secondarySystemId: secondarySystemId ?? this.secondarySystemId,
      educationTypeId: educationTypeId ?? this.educationTypeId,
      userType: userType ?? this.userType,
      email: email ?? this.email,
      isBanned: isBanned ?? this.isBanned,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      fullName: fullName ?? this.fullName,
      qrCodeUrl: qrCodeUrl ?? this.qrCodeUrl,
      isProfileCompleted: isProfileCompleted ?? this.isProfileCompleted,
      profileCompletedFieldsCount:
      profileCompletedFieldsCount ?? this.profileCompletedFieldsCount,
      profileRemainingFieldsCount:
      profileRemainingFieldsCount ?? this.profileRemainingFieldsCount,
      grade: grade ?? this.grade,
      educationType: educationType ?? this.educationType,
      governorate: governorate ?? this.governorate,
      directorate: directorate ?? this.directorate,
      school: school ?? this.school,
      newSchool: newSchool ?? this.newSchool,
      isPhoneVerified: isPhoneVerified ?? this.isPhoneVerified,
      isDependent: isDependent ?? this.isDependent,
      lastActiveTime: lastActiveTime ?? this.lastActiveTime,
      totalInteractionDuration:
      totalInteractionDuration ?? this.totalInteractionDuration,
      isPendingDeletion: isPendingDeletion ?? this.isPendingDeletion,
      deletionGracePeriodEndDate:
      deletionGracePeriodEndDate ?? this.deletionGracePeriodEndDate,
      teacherTrackStages: teacherTrackStages ?? this.teacherTrackStages,
    );
  }
}

@JsonSerializable()
class TeacherTrackStageModel {
  String? userId;
  String? trackId;
  String? stageId;
  TeacherTrackStageStageModel? stage;
  TeacherTrackStageTrackModel? track;

  TeacherTrackStageModel({
    this.userId,
    this.trackId,
    this.stageId,
    this.stage,
    this.track,
  });

  factory TeacherTrackStageModel.fromJson(Map<String, dynamic> json) =>
      _$TeacherTrackStageModelFromJson(json);

  Map<String, dynamic> toJson() => _$TeacherTrackStageModelToJson(this);
}

@JsonSerializable()
class TeacherTrackStageStageModel {
  String? id;
  String? code;
  Name? descriptions;

  TeacherTrackStageStageModel({this.id, this.code, this.descriptions});

  factory TeacherTrackStageStageModel.fromJson(Map<String, dynamic> json) =>
      _$TeacherTrackStageStageModelFromJson(json);

  Map<String, dynamic> toJson() => _$TeacherTrackStageStageModelToJson(this);
}

@JsonSerializable()
class TeacherTrackStageTrackModel {
  String? id;
  String? name;

  TeacherTrackStageTrackModel({this.id, this.name});

  factory TeacherTrackStageTrackModel.fromJson(Map<String, dynamic> json) =>
      _$TeacherTrackStageTrackModelFromJson(json);

  Map<String, dynamic> toJson() => _$TeacherTrackStageTrackModelToJson(this);

  Name? get descriptions {
    if (name == null) return null;
    try {
      final decoded = jsonDecode(name!) as Map<String, dynamic>;
      return Name.fromJson(decoded);
    } catch (_) {
      return Name(ar: name, en: name);
    }
  }
}
