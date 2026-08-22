import 'package:freezed_annotation/freezed_annotation.dart';

part 'guest_login_model.g.dart';

@JsonSerializable(includeIfNull: false)
class GuestLoginModel {

  String? deviceId;
  String? educationTypeId;
  String? gradeId;
  String? divisionId;
  // String loginWay;

  // @JsonKey(name: "flag_logout")
  // int? flagLogout;
  //
  // @JsonKey(name: "restore_account")
  // int? restoreAccount;

  GuestLoginModel({required this.deviceId,required this.educationTypeId,required this.gradeId,required this.divisionId});

  Map<String, dynamic> toJson() => _$GuestLoginModelToJson(this);

  factory GuestLoginModel.fromJson(Map<String, dynamic> json) =>
      _$GuestLoginModelFromJson(json);
}
