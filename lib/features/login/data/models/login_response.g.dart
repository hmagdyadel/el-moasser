// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LoginDataModel _$LoginDataModelFromJson(Map<String, dynamic> json) =>
    LoginDataModel(
      accessToken: json['accessToken'] as String,
      refreshToken: json['refreshToken'] as String,
      userData: UserDataModel.fromJson(json['user'] as Map<String, dynamic>),
      actAsChild: json['actAsChild'] as bool?,
      childUserData: json['childUserData'] == null
          ? null
          : UserDataModel.fromJson(
              json['childUserData'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$LoginDataModelToJson(LoginDataModel instance) =>
    <String, dynamic>{
      'accessToken': instance.accessToken,
      'refreshToken': instance.refreshToken,
      'user': instance.userData,
      'childUserData': instance.childUserData,
      'actAsChild': instance.actAsChild,
    };

UserDataModel _$UserDataModelFromJson(
  Map<String, dynamic> json,
) => UserDataModel(
  gender: json['gender'] as String?,
  newSchool: json['newSchool'] == null
      ? null
      : UserSchoolModel.fromJson(json['newSchool'] as Map<String, dynamic>),
  isDependent: json['isDependent'] as bool?,
  lastActiveTime: json['lastActiveTime'] as String?,
  totalInteractionDuration: (json['totalInteractionDuration'] as num?)?.toInt(),
  profileImage: json['profileImage'] as String?,
  firstName: json['firstName'] as String?,
  lastName: json['lastName'] as String?,
  educationType: json['educationType'] == null
      ? null
      : EductionTypeModel.fromJson(
          json['educationType'] as Map<String, dynamic>,
        ),
  secondarySystemId: json['secondarySystemId'] as String?,
  grade: json['grade'] == null
      ? null
      : GradesModel.fromJson(json['grade'] as Map<String, dynamic>),
  id: json['id'] as String?,
  points: (json['points'] as num?)?.toInt(),
  isBanned: json['isBanned'] as bool?,
  userCode: json['userCode'] as String?,
  dateOfBirth: json['dateOfBirth'] as String?,
  divisionId: json['divisionId'] as String?,
  dirId: json['dirId'] as String?,
  educationTypeId: json['educationTypeId'] as String?,
  externalCode: json['externalCode'] as String?,
  govId: json['govId'] as String?,
  gradeId: json['gradeId'] as String?,
  identityUserId: json['identityUserId'] as String?,
  schoolId: json['schoolId'] as String?,
  referralCode: json['referralCode'] as String?,
  stageId: json['stageId'] as String?,
  userType: json['userType'] as String?,
  email: json['email'] as String?,
  phoneNumber: json['phoneNumber'] as String?,
  fullName: json['fullName'] as String?,
  qrCodeUrl: json['qrCodeUrl'] as String?,
  isProfileCompleted: json['isProfileCompleted'] as bool?,
  profileCompletedFieldsCount: (json['profileCompletedFieldsCount'] as num?)
      ?.toInt(),
  profileRemainingFieldsCount: (json['profileRemainingFieldsCount'] as num?)
      ?.toInt(),
  governorate: json['governorate'] == null
      ? null
      : UserGovernoateModel.fromJson(
          json['governorate'] as Map<String, dynamic>,
        ),
  directorate: json['directorate'] == null
      ? null
      : UserDirectorateModel.fromJson(
          json['directorate'] as Map<String, dynamic>,
        ),
  school: json['school'] == null
      ? null
      : UserSchoolModel.fromJson(json['school'] as Map<String, dynamic>),
  isPhoneVerified: json['isPhoneVerified'] as bool?,
  isPendingDeletion: json['isPendingDeletion'] as bool?,
  deletionGracePeriodEndDate: json['deletionGracePeriodEndDate'] as String?,
  teacherTrackStages: (json['teacherTrackStages'] as List<dynamic>?)
      ?.map((e) => TeacherTrackStageModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$UserDataModelToJson(UserDataModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'identityUserId': instance.identityUserId,
      'gender': instance.gender,
      'profileImage': instance.profileImage,
      'userCode': instance.userCode,
      'referralCode': instance.referralCode,
      'externalCode': instance.externalCode,
      'dateOfBirth': instance.dateOfBirth,
      'points': instance.points,
      'govId': instance.govId,
      'dirId': instance.dirId,
      'schoolId': instance.schoolId,
      'stageId': instance.stageId,
      'gradeId': instance.gradeId,
      'divisionId': instance.divisionId,
      'secondarySystemId': instance.secondarySystemId,
      'educationTypeId': instance.educationTypeId,
      'userType': instance.userType,
      'email': instance.email,
      'isBanned': instance.isBanned,
      'phoneNumber': instance.phoneNumber,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'fullName': instance.fullName,
      'qrCodeUrl': instance.qrCodeUrl,
      'isProfileCompleted': instance.isProfileCompleted,
      'profileCompletedFieldsCount': instance.profileCompletedFieldsCount,
      'profileRemainingFieldsCount': instance.profileRemainingFieldsCount,
      'grade': instance.grade,
      'educationType': instance.educationType,
      'governorate': instance.governorate,
      'directorate': instance.directorate,
      'school': instance.school,
      'newSchool': instance.newSchool,
      'isPhoneVerified': instance.isPhoneVerified,
      'teacherTrackStages': instance.teacherTrackStages,
      'isDependent': instance.isDependent,
      'lastActiveTime': instance.lastActiveTime,
      'totalInteractionDuration': instance.totalInteractionDuration,
      'isPendingDeletion': instance.isPendingDeletion,
      'deletionGracePeriodEndDate': instance.deletionGracePeriodEndDate,
    };

TeacherTrackStageModel _$TeacherTrackStageModelFromJson(
  Map<String, dynamic> json,
) => TeacherTrackStageModel(
  userId: json['userId'] as String?,
  trackId: json['trackId'] as String?,
  stageId: json['stageId'] as String?,
  stage: json['stage'] == null
      ? null
      : TeacherTrackStageStageModel.fromJson(
          json['stage'] as Map<String, dynamic>,
        ),
  track: json['track'] == null
      ? null
      : TeacherTrackStageTrackModel.fromJson(
          json['track'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$TeacherTrackStageModelToJson(
  TeacherTrackStageModel instance,
) => <String, dynamic>{
  'userId': instance.userId,
  'trackId': instance.trackId,
  'stageId': instance.stageId,
  'stage': instance.stage,
  'track': instance.track,
};

TeacherTrackStageStageModel _$TeacherTrackStageStageModelFromJson(
  Map<String, dynamic> json,
) => TeacherTrackStageStageModel(
  id: json['id'] as String?,
  code: json['code'] as String?,
  descriptions: json['descriptions'] == null
      ? null
      : Name.fromJson(json['descriptions'] as Map<String, dynamic>),
);

Map<String, dynamic> _$TeacherTrackStageStageModelToJson(
  TeacherTrackStageStageModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'code': instance.code,
  'descriptions': instance.descriptions,
};

TeacherTrackStageTrackModel _$TeacherTrackStageTrackModelFromJson(
  Map<String, dynamic> json,
) => TeacherTrackStageTrackModel(
  id: json['id'] as String?,
  name: json['name'] as String?,
);

Map<String, dynamic> _$TeacherTrackStageTrackModelToJson(
  TeacherTrackStageTrackModel instance,
) => <String, dynamic>{'id': instance.id, 'name': instance.name};
