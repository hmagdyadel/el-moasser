import 'package:json_annotation/json_annotation.dart';

part 'api_response_model.g.dart';

@JsonSerializable(genericArgumentFactories: true)
class ApiResponse<T> {
  final T? value;
  final bool isSuccess;
  final int? status;
  final String? errorMessage;
  final String? successMessage;
  final Map<String, List<String>>? validations;

  ApiResponse({
    this.value,
    required this.isSuccess,
    this.status,
    this.errorMessage,
    this.successMessage,
    this.validations,
  });

  factory ApiResponse.fromJson(
      Map<String, dynamic> json,
      T Function(Object?) fromJsonT,
      ) =>
      _$ApiResponseFromJson(json, fromJsonT);

  Map<String, dynamic> toJson(Object Function(T) toJsonT) =>
      _$ApiResponseToJson(this, toJsonT);
}
