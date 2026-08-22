// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'api_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ApiResponse<T> _$ApiResponseFromJson<T>(
  Map<String, dynamic> json,
  T Function(Object? json) fromJsonT,
) => ApiResponse<T>(
  value: _$nullableGenericFromJson(json['value'], fromJsonT),
  isSuccess: json['isSuccess'] as bool,
  status: (json['status'] as num?)?.toInt(),
  errorMessage: json['errorMessage'] as String?,
  successMessage: json['successMessage'] as String?,
  validations: (json['validations'] as Map<String, dynamic>?)?.map(
    (k, e) =>
        MapEntry(k, (e as List<dynamic>).map((e) => e as String).toList()),
  ),
);

Map<String, dynamic> _$ApiResponseToJson<T>(
  ApiResponse<T> instance,
  Object? Function(T value) toJsonT,
) => <String, dynamic>{
  'value': _$nullableGenericToJson(instance.value, toJsonT),
  'isSuccess': instance.isSuccess,
  'status': instance.status,
  'errorMessage': instance.errorMessage,
  'successMessage': instance.successMessage,
  'validations': instance.validations,
};

T? _$nullableGenericFromJson<T>(
  Object? input,
  T Function(Object? json) fromJson,
) => input == null ? null : fromJson(input);

Object? _$nullableGenericToJson<T>(
  T? input,
  Object? Function(T value) toJson,
) => input == null ? null : toJson(input);
