import 'package:freezed_annotation/freezed_annotation.dart';

part 'login_request.g.dart';

@JsonSerializable(includeIfNull: false)
class LoginRequest {

  String username;
  String password;
 // String loginWay;

  // @JsonKey(name: "flag_logout")
  // int? flagLogout;
  //
  // @JsonKey(name: "restore_account")
  // int? restoreAccount;

  LoginRequest({required this.username,required this.password});

  Map<String, dynamic> toJson() => _$LoginRequestToJson(this);

  factory LoginRequest.fromJson(Map<String, dynamic> json) =>
      _$LoginRequestFromJson(json);
}
