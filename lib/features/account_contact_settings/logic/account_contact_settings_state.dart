// features/account_contact_settings/logic/account_contact_settings_state.dart

import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/models/success_screen_arguments.dart';

part 'account_contact_settings_state.freezed.dart';

@Freezed()
class AccountContactSettingsState with _$AccountContactSettingsState {
  const factory AccountContactSettingsState.initial() = _Initial;
  const factory AccountContactSettingsState.loading() = Loading;
  const factory AccountContactSettingsState.loaded() = Loaded;
  const factory AccountContactSettingsState.emptyInput() = EmptyInput;

  const factory AccountContactSettingsState.invalidInput({
    required String message,
  }) = InvalidInput;

  const factory AccountContactSettingsState.validationErrors({
    required List<String> errors,
  }) = ValidationErrors;

  /// Password confirmed — navigate to identifier input screen
  const factory AccountContactSettingsState.passwordVerified() = PasswordVerified;

  /// OTP sent — navigate to OTP screen
  const factory AccountContactSettingsState.otpSent() = OtpSent;

  /// OTP verified — navigate to success screen
  const factory AccountContactSettingsState.success(
      SuccessScreenArguments args,
      ) = Success;

  const factory AccountContactSettingsState.error({
    required String message,
    Map<String, List<String>>? fieldErrors,
  }) = Error;
  const factory AccountContactSettingsState.otpSkipped() = OtpSkipped;
}