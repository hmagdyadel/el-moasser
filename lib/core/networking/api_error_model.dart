import 'package:easy_localization/easy_localization.dart';
import 'package:json_annotation/json_annotation.dart';
part 'api_error_model.g.dart';

@JsonSerializable()
class ApiErrorModel {
  final int? status;
  final dynamic value;
  final String? errorMessage;
  final int? code;
  final Map<String, List<String>>? validations;
  ApiErrorModel({
    this.status,
    this.errorMessage,
    this.value,
    this.validations,
    this.code,
  });

  /// The message to actually show the user.
  ///
  /// The server reports field-level problems (attachment too large, description
  /// too long, …) in [validations] and often leaves [errorMessage] null for
  /// those responses. Showing only [errorMessage] therefore surfaced a blank or
  /// generic toast instead of the real reason, so both are combined here and a
  /// localized fallback is used when the server said nothing usable.
  /// Matches a bare machine code such as `Course.NotOwner` or
  /// `Token.Expired` — dotted, no spaces. The API returns these in
  /// [errorMessage] as well as in the error code, and they are not something to
  /// put in front of a user.
  static final RegExp _machineCode = RegExp(r'^[A-Za-z][A-Za-z0-9]*(\.[A-Za-z][A-Za-z0-9]*)+$');

  String get displayMessage {
    final lines = <String>[];

    final message = errorMessage?.trim();
    if (message != null &&
        message.isNotEmpty &&
        message != 'null' &&
        !_machineCode.hasMatch(message)) {
      lines.add(message);
    }

    validations?.forEach((_, messages) {
      for (final message in messages) {
        final line = message.trim();
        if (line.isNotEmpty && !lines.contains(line)) lines.add(line);
      }
    });

    if (lines.isEmpty) return 'unexpected_error'.tr();
    return lines.join('\n');
  }

  factory ApiErrorModel.fromJson(Map<String, dynamic> json) =>
      _$ApiErrorModelFromJson(json);

  Map<String, dynamic> toJson() => _$ApiErrorModelToJson(this);

  ApiErrorModel copyWith({
    int? status,
    String? errorMessage,
    int? code,
    Map<String, List<String>>? validations,
  }) {
    return ApiErrorModel(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      code: code ?? this.code,
      validations: validations ?? this.validations,
    );
  }

}