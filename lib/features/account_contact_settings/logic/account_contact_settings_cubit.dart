import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/helpers/user_utilities.dart';
import '../../../core/networking/api_result.dart';
import '../../register/data/models/resend_otp.dart';
import '../data/enums/flow_type.dart';
import '../data/models/phone_verification_request.dart';
import '../data/models/reset_phone_email_request.dart';
import '../data/repos/account_contact_settings_repo.dart';
import 'account_contact_settings_state.dart';

class AccountContactSettingsCubit extends Cubit<AccountContactSettingsState> {
  final AccountContactSettingsRepo _repo;
  final FlowType flowType;

  AccountContactSettingsCubit(this._repo, {required this.flowType})
    : super(const AccountContactSettingsState.initial());

  // Controllers
  final identifier = TextEditingController(); // phone or email (all flows)
  final password = TextEditingController(); // only used in update flows

  int resendOtpCount = 0;
  Timer? _debounce;

  bool get canSkipOtp => resendOtpCount >= 3;

  // ─────────────────────────────────────────────
  // Step 1: Entry point called by IdentifierInputScreen
  // - verifyPhone  → sends OTP directly via resendPhoneOtp
  // - updatePhone/updateEmail → password screen calls submitPassword() instead
  // ─────────────────────────────────────────────
  Future<void> submitIdentifier() async {
    final value = identifier.text;
    if (value.isEmpty || !_isPhoneNumber(value)) {
      emit(AccountContactSettingsState.validationErrors(
        errors: ['phone_hint_error'],
      ));
      return;
    }
    emit(const AccountContactSettingsState.loading());
    // For verifyPhone — go directly to OTP screen, no API call needed
    // Backend already knows the phone from the token
    emit(const AccountContactSettingsState.otpSent());
  }

  // ─────────────────────────────────────────────
  // Step 1 (update flows): Password screen submits password only
  // ─────────────────────────────────────────────
  Future<void> submitPassword() async {
    emit(const AccountContactSettingsState.loading());

    final response = await _repo.updatePhoneEmail(
      ResetPhoneEmailRequest(currentPassword: password.text),
    );

    response.when(
      success: (_) =>
          emit(const AccountContactSettingsState.passwordVerified()),
      failure: (e) => emit(
        AccountContactSettingsState.error(message: e.errorMessage ?? ''),
      ),
    );
  }

  // ─────────────────────────────────────────────
  // Step 2 (update flows): New identifier submitted → call updatePhoneEmail
  // with password + new phone/email, backend sends OTP
  // ─────────────────────────────────────────────
  Future<void> submitNewIdentifier() async {
    final value = identifier.text;
    final isEmail = flowType.isEmailFlow;
    if (value.isEmpty || (isEmail ? !_isEmailValid(value) : !_isPhoneNumber(value))) {
      emit(AccountContactSettingsState.validationErrors(
        errors: [isEmail ? 'email_hint_error' : 'phone_hint_error'],
      ));
      return;
    }
    emit(const AccountContactSettingsState.loading());

    final response = await _repo.updatePhoneEmail(
      ResetPhoneEmailRequest(
        currentPassword: password.text,
        newPhone: flowType == FlowType.updatePhone ? identifier.text : null,
        newEmail: flowType == FlowType.updateEmail ? identifier.text : null,
      ),
    );

    response.when(
      success: (_) => emit(const AccountContactSettingsState.otpSent()),
      failure: (e) => emit(
        AccountContactSettingsState.error(message: e.errorMessage ?? ''),
      ),
    );
  }

  // ─────────────────────────────────────────────
  // OTP Screen: verify the code
  // ─────────────────────────────────────────────
  Future<void> verifyOtp(String otp, {required BuildContext context}) async {
    emit(const AccountContactSettingsState.loading());

    if (flowType == FlowType.verifyPhone) {
      final response = await _repo.phoneVerification(
        PhoneVerificationRequest(otpCode: otp),
      );
      response.when(
        success: (_) {
          // Optimistically update verification status locally
          final user = UserUtilities().loginData?.userData;
          if (user != null) {
            user.isPhoneVerified = true;
            UserUtilities().userDataForActiveAccount = user;
          }
          
          emit(
            AccountContactSettingsState.success(
              flowType.successArguments(context),
            ),
          );
        },
        failure: (e) => emit(
          AccountContactSettingsState.error(message: e.errorMessage ?? ''),
        ),
      );
    } else {
      final response = await _repo.verifyPhoneEmail(
        VerifyPhoneEmailRequest(
          otpCode: otp,
          newValue: identifier.text, // email or phone — backend handles both
        ),
      );
      response.when(
        success: (_) => emit(
          AccountContactSettingsState.success(
            flowType.successArguments(context),
          ),
        ),
        failure: (e) => emit(
          AccountContactSettingsState.error(message: e.errorMessage ?? ''),
        ),
      );
    }
  }

  // ─────────────────────────────────────────────
  // OTP Screen: resend OTP
  // ─────────────────────────────────────────────
  Future<void> resendOtp() async {
    if (flowType == FlowType.verifyPhone) {
      final user = UserUtilities().userDataForActiveAccount;
      final phone = user?.phoneNumber;
      final userId = user?.identityUserId;

      if (phone == null || phone.isEmpty) {
        emit(AccountContactSettingsState.error(
          message: 'phone_hint_error',
        ));
        return;
      }

      final response = await _repo.resendPhoneOtp(
        ResentOTPModel(
          phoneNumber: phone,
          userId: userId,
        ),
      );
      response.when(
        success: (_) {
          resendOtpCount++;
          emit(const AccountContactSettingsState.loaded());
        },
        failure: (e) => emit(
          AccountContactSettingsState.error(message: e.errorMessage ?? ''),
        ),
      );
    } else {
      final response = await _repo.updatePhoneEmail(
        ResetPhoneEmailRequest(
          currentPassword: password.text,
          newPhone: flowType == FlowType.updatePhone
              ? identifier.text
              : null,
          newEmail: flowType == FlowType.updateEmail ? identifier.text : null,
        ),
      );
      response.when(
        success: (_) {
          resendOtpCount++;
          emit(const AccountContactSettingsState.loaded());
        },
        failure: (e) => emit(
          AccountContactSettingsState.error(message: e.errorMessage ?? ''),
        ),
      );
    }
  }

  // ─────────────────────────────────────────────
  // OTP Screen: skip after 3 resends
  // ─────────────────────────────────────────────
  void skipOtpVerification() {
    // treat skip as success — navigate forward
    // context is not available here; emit a dedicated state or
    // handle in the screen's BlocListener
    emit(const AccountContactSettingsState.otpSkipped());
  }

  // ─────────────────────────────────────────────
  // Live validation on identifier field
  // ─────────────────────────────────────────────
  void onIdentifierChanged(String value) {
    if (state is Error || state is ValidationErrors) {
      emit(const AccountContactSettingsState.initial());
    }

    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 800), () {
      if (value.isEmpty) return;

      final isValid = flowType.isEmailFlow
          ? _isEmailValid(value)
          : _isPhoneNumber(value);

      if (!isValid) {
        emit(
          AccountContactSettingsState.validationErrors(
            errors: [
              flowType.isEmailFlow ? 'email_hint_error' : 'phone_hint_error',
            ],
          ),
        );
      }
    });
  }

  bool _isPhoneNumber(String v) => RegExp(r'^01[0-2]\d{8}$').hasMatch(v);

  bool _isEmailValid(String v) =>
      RegExp(r'^[\w-]+(\.[\w-]+)*@([\w-]+\.)+[a-zA-Z]{2,7}$').hasMatch(v);

  void resetState() => emit(const AccountContactSettingsState.initial());

  @override
  Future<void> close() {
    identifier.dispose();
    password.dispose();
    _debounce?.cancel();
    return super.close();
  }
}
