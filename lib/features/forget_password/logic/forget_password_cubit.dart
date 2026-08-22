import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/networking/api_error_model.dart';
import 'package:el_moasser_app/core/networking/api_result.dart';
import 'package:el_moasser_app/features/forget_password/data/model/reset_password_request.dart';
import 'package:el_moasser_app/features/forget_password/data/model/send_otp_request.dart';
import 'package:el_moasser_app/features/forget_password/data/model/send_otp_response.dart';
import 'package:el_moasser_app/features/forget_password/data/repo/forget_password_repo.dart';
import 'package:el_moasser_app/features/forget_password/logic/forget_password_states.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/validators/password_validator.dart';
import '../data/model/check_otp_request.dart';
import '../data/model/check_otp_response.dart';

class ForgetPasswordCubit extends Cubit<ForgetPasswordStates> {
  final ForgetPasswordRepo _repo;

  ForgetPasswordCubit(this._repo) : super(const ForgetPasswordStates.initial());

  final TextEditingController user = TextEditingController();
  int currentStep = 0;
  Timer? _identifierDebounce;
  SendOtpResponse? sendOtpResponse;
  CheckOtpResponse? checkOtpResponse;
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  List<bool> stepCompleted = List.generate(4, (index) => false);
  List<String> steps = [
    "phoneNumber_or_email_".tr(),
    "otp".tr(),
    "reset_password".tr(),
  ];

  Map<String, bool> getPasswordValidationStatus(String password) {
    return PasswordValidator.getValidationStatus(password);
  }

  void onPasswordChanged(String password) {
    final errors = PasswordValidator.validate(password);

    if (state is! ValidationErrors) {
      if (errors.isNotEmpty) {
        emit(ForgetPasswordStates.validationErrors(errors: errors));
      } else {
        emit(const ForgetPasswordStates.loaded());
      }
    }
  }

  void nextStep() {
    // check for phone  or email
    if (currentStep == 0) {
      if (user.text.isEmpty) {
        //context.showErrorToast("phone_or_email_error".tr());
        emit(
          ForgetPasswordStates.error(
            message: ApiErrorModel(errorMessage: "phone_or_email_error".tr()),
          ),
        );
      } else {
        sendOtp(goToNext: true);
      }
    } else if (currentStep == 2) {
      final isValid = validateResetPassword();
      if (isValid) {
        resetPassword(checkOtpResponse?.resetToken);
      }
    }
  }

  void sendOtp({required bool goToNext}) async {
    emit(const ForgetPasswordStates.loading());
    try {
      final response = await _repo.sendOtp(
        SendOtpRequest(
          identifier: user.text,
          identifierType: isPhoneNumber(user.text) ? "phone" : "email",
        ),
      );
      response.when(
        success: (response) {
          sendOtpResponse = response;
          if (goToNext) {
            currentStep = currentStep + 1;
          }
          emit(ForgetPasswordStates.success(response));
        },
        failure: (error) {
          emit(ForgetPasswordStates.error(message: error));
        },
      );
    } catch (e) {
      emit(
        ForgetPasswordStates.error(
          message: ApiErrorModel(errorMessage: e.toString()),
        ),
      );
    }
  }

  void checkOtp(String otpCode) async {
    emit(const ForgetPasswordStates.loading());

    try {
      final response = await _repo.checkOtp(
        CheckOtpRequest(otpCode: otpCode, identifier: user.text),
      );
      response.when(
        success: (response) {
          checkOtpResponse = response;
          currentStep = currentStep + 1;
          emit(ForgetPasswordStates.success(response));
        },
        failure: (error) {
          emit(ForgetPasswordStates.error(message: error));
        },
      );
    } catch (e) {
      emit(
        ForgetPasswordStates.error(
          message: ApiErrorModel(errorMessage: e.toString()),
        ),
      );
    }
  }

  //ResetPasswordResponse? resetPasswordResponse;
  void resetPassword(String? resetToken) async {
    emit(const ForgetPasswordStates.loading());
    if (passwordController.text.isEmpty ||
        confirmPasswordController.text.isEmpty) {
      emit(const ForgetPasswordStates.emptyInput());
    }
    try {
      final response = await _repo.resetPassword(
        ResetPasswordRequest(
          resetToken: resetToken,
          newPassword: passwordController.text,
          confirmPassword: confirmPasswordController.text,
        ),
      );
      response.when(
        success: (response) {
          // resetPasswordResponse = response;
          emit(ForgetPasswordStates.successRestPassword());
        },
        failure: (error) {
          emit(ForgetPasswordStates.error(message: error));
        },
      );
    } catch (e) {
      emit(
        ForgetPasswordStates.error(
          message: ApiErrorModel(errorMessage: e.toString()),
        ),
      );
    }
  }

  void onBackPress(int step) {
    emit(ForgetPasswordStates.loading());
    // Update current step
    currentStep = step;

    // If going backward, reset completion status for current and subsequent steps
    if (step < stepCompleted.length - 1) {
      for (int i = step + 1; i < stepCompleted.length; i++) {
        stepCompleted[i] = false;
      }
    }
    emit(ForgetPasswordStates.success(sendOtpResponse));
  }

  bool isPhoneNumber(String param) {
    RegExp phoneRegex = RegExp(r'^01[0-2]\d{8}$');

    return phoneRegex.hasMatch(param);
  }



  void onConfirmPasswordChanged(String confirmPassword) {
    final error = PasswordValidator.validateConfirmPassword(
      passwordController.text,
      confirmPassword,
    );

    if (state is! ValidationErrors) {
      if (error != null) {
        emit(
          ForgetPasswordStates.validationErrors(
            errors: ["confirm_password_hint"],
          ),
        );
      } else {
        emit(const ForgetPasswordStates.loaded());
      }
    }
  }

  String? validateConfirmPassword(String password, String confirmPassword) {
    return PasswordValidator.validateConfirmPassword(password, confirmPassword);
  }

  bool validateResetPassword() {
    emit(const ForgetPasswordStates.loading());
    final List<String> errors = [];

    final passwordErrors = PasswordValidator.validate(passwordController.text);
    if (passwordErrors.isNotEmpty) {
      errors.add("password_hint");
    }

    final confirmPasswordError = PasswordValidator.validateConfirmPassword(
      passwordController.text,
      confirmPasswordController.text,
    );
    if (confirmPasswordError != null) {
      errors.add("confirm_password_hint");
    }

    if (errors.isNotEmpty) {
      emit(ForgetPasswordStates.validationErrors(errors: errors));
      return false;
    }

    return true;
  }

  void onIdentifierChanged(String identifier) {
    // Clear any existing errors immediately when user starts typing
    if (state is Error || state is ValidationErrors) {
      emit(const ForgetPasswordStates.initial());
    }

    _identifierDebounce?.cancel();

    _identifierDebounce = Timer(const Duration(milliseconds: 800), () {
      if (identifier.isEmpty) {
        return;
      }

      // Check if it's a valid phone or email
      bool isValid = isPhoneNumber(identifier) || isEmailValid(identifier);

      if (!isValid) {
        emit(
          ForgetPasswordStates.validationErrors(
            errors: ["phone_or_email_error"],
          ),
        );
      }
    });
  }

  bool isEmailValid(String email) {
    final emailRegex = RegExp(r'^[\w-]+(\.[\w-]+)*@([\w-]+\.)+[a-zA-Z]{2,7}$');
    return emailRegex.hasMatch(email);
  }

  @override
  Future<void> close() {
    user.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    _identifierDebounce?.cancel();
    return super.close();
  }
}
