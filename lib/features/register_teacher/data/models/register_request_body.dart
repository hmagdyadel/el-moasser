// import 'package:json_annotation/json_annotation.dart';
//
// part 'register_request_body.g.dart';
//
// @JsonSerializable(includeIfNull: false)
// class RegisterRequestBody {
//   String? email;
//
//   String? username;
//
//   String? phoneNumber;
//
//   String? password;
//
//   String? gender;
//
//   String? userType;
//
//   String? userCode;
//
//   String? referralCode;
//
//   String? externalCode;
//
//   String? dateOfBirth;
//
//   String? gradeId;
//   String? educationTypeId;
//   String? firstName;
//   String? lastName;
//   String? divisionId;
//
//   @JsonKey(name: "profilePictureUrl")
//   String? profilePictureUrl;
//
//   RegisterRequestBody({
//     this.email,
//     this.username,
//     this.phoneNumber,
//     this.password,
//     this.gender,
//     this.userType,
//     this.userCode,
//     this.referralCode,
//     this.externalCode,
//     this.dateOfBirth,
//     this.gradeId,
//     this.firstName,
//     this.lastName,
//     this.profilePictureUrl,
//     this.educationTypeId,
//     this.divisionId,
//   });
//
//   factory RegisterRequestBody.fromJson(Map<String, dynamic> json) =>
//       _$RegisterRequestBodyFromJson(json);
//
//   Map<String, dynamic> toJson() => _$RegisterRequestBodyToJson(this);
// }
