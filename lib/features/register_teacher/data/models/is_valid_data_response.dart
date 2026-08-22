// import 'package:json_annotation/json_annotation.dart';
//
// part 'is_valid_data_response.g.dart';
//
// @JsonSerializable()
// class IsValidDataResponse {
//   bool? status;
//   String? message;
//   @JsonKey(name: 'errors')
//   List<ErrorResponse>? errors;
//
//   IsValidDataResponse({this.status, this.message, this.errors});
//
//   factory IsValidDataResponse.fromJson(Map<String, dynamic> json) =>
//       _$IsValidDataResponseFromJson(json);
//
//   Map<String, dynamic> toJson() => _$IsValidDataResponseToJson(this);
// }
//
// @JsonSerializable()
// class ErrorResponse {
//   @JsonKey(name: 'access')
//   AccessErrors? access;
//
//   ErrorResponse({this.access});
//
//   factory ErrorResponse.fromJson(Map<String, dynamic> json) =>
//       _$ErrorResponseFromJson(json);
//
//   Map<String, dynamic> toJson() => _$ErrorResponseToJson(this);
// }
//
// @JsonSerializable()
// class AccessErrors {
//   @JsonKey(name: 'phone')
//   List<String>? phone;
//   @JsonKey(name: 'email')
//   List<String>? email;
//
//   AccessErrors({this.phone, this.email});
//
//   factory AccessErrors.fromJson(Map<String, dynamic> json) =>
//       _$AccessErrorsFromJson(json);
//
//   Map<String, dynamic> toJson() => _$AccessErrorsToJson(this);
// }