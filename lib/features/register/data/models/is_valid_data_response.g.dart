// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'is_valid_data_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

IsValidDataResponse _$IsValidDataResponseFromJson(Map<String, dynamic> json) =>
    IsValidDataResponse(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      errors: (json['errors'] as List<dynamic>?)
          ?.map((e) => ErrorResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$IsValidDataResponseToJson(
  IsValidDataResponse instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'errors': instance.errors,
};

ErrorResponse _$ErrorResponseFromJson(Map<String, dynamic> json) =>
    ErrorResponse(
      access: json['access'] == null
          ? null
          : AccessErrors.fromJson(json['access'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ErrorResponseToJson(ErrorResponse instance) =>
    <String, dynamic>{'access': instance.access};

AccessErrors _$AccessErrorsFromJson(Map<String, dynamic> json) => AccessErrors(
  phone: (json['phone'] as List<dynamic>?)?.map((e) => e as String).toList(),
  email: (json['email'] as List<dynamic>?)?.map((e) => e as String).toList(),
);

Map<String, dynamic> _$AccessErrorsToJson(AccessErrors instance) =>
    <String, dynamic>{'phone': instance.phone, 'email': instance.email};
