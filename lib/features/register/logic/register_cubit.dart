import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/helpers/device_utilities.dart';
import '../../../core/helpers/user_utilities.dart';
import '../../../core/networking/api_result.dart';
import '../../../core/validators/email_validator.dart';
import '../../../core/validators/name_validator.dart';
import '../../../core/validators/password_validator.dart';
import '../../../core/validators/phone_validator.dart';
import '../../../core/constants/app_enums.dart';
import '../data/models/register_request_body.dart';
import '../data/models/resend_otp.dart';
import '../data/models/separate_child_request.dart';
import '../data/models/verify_otp.dart';
import '../data/repos/register_repo.dart';
import '../domain/use_cases/validate_education_info_use_case.dart';
import '../domain/use_cases/validate_login_info_use_case.dart';
import '../domain/use_cases/validate_personal_info_use_case.dart';

import 'register_state.dart';

class RegisterCubit extends Cubit<RegisterStates> {
  final RegisterRepo _repo;

  // Use Cases
  late final ValidatePersonalInfoUseCase _validatePersonalInfoUseCase;
  late final ValidateLoginInfoUseCase _validateLoginInfoUseCase;
  late final ValidateEducationInfoUseCase _validateEducationInfoUseCase;
  late RegisterRequestBody registerRequestBody = RegisterRequestBody();

  RegisterCubit(this._repo) : super(const RegisterStates.initial()) {
    _validatePersonalInfoUseCase = ValidatePersonalInfoUseCase();
    _validateLoginInfoUseCase = ValidateLoginInfoUseCase();
    _validateEducationInfoUseCase = ValidateEducationInfoUseCase();
    gender = GenderTypeEnum.male.name;
    final stepCount = UserUtilities().registrationUserType == UserTypeEnum.student.name ? 4 : 3;
    stepCompleted = List.generate(stepCount, (_) => false);
    _initFromGoogleUser();
  }

  /// True when registration was started from a social (Google / Apple) login,
  /// in which case the password / confirm password step is skipped entirely.
  bool get isSocialRegister =>
      UserUtilities().registrationGoogleUser != null ||
      UserUtilities().registrationAppleUser != null;

  void _initFromGoogleUser() async {
    final gUser = UserUtilities().registrationGoogleUser;
    if (gUser != null) {
      fullName.text = gUser.name;
      email.text = gUser.email;
      final deviceId = await DeviceUtilities().getUniqueDeviceId();
      registerRequestBody.provider = 'google';
      registerRequestBody.idProvider = gUser.id;
      registerRequestBody.accessTokenProvider = gUser.accessToken;
      registerRequestBody.deviceId = deviceId;
      registerRequestBody.userId = gUser.userId;
      return;
    }

    // Apple only returns name/email on the very first sign-in, so both may be
    // empty here and the user fills them in manually.
    final aUser = UserUtilities().registrationAppleUser;
    if (aUser != null) {
      fullName.text = aUser.name;
      email.text = aUser.email ?? '';
      final deviceId = await DeviceUtilities().getUniqueDeviceId();
      registerRequestBody.provider = 'apple';
      registerRequestBody.idProvider = aUser.id;
      registerRequestBody.accessTokenProvider = aUser.identityToken;
      registerRequestBody.deviceId = deviceId;
      registerRequestBody.userId = aUser.userId;
    }
  }

  // Controllers
  final birthDate = TextEditingController();
  final fullName = TextEditingController();
  final phoneNumber = TextEditingController();
  final email = TextEditingController();
  final password = TextEditingController();
  final confirmPassword = TextEditingController();

  // Form data
  late String gender;
  bool isTermsAccepted = false;
  XFile? profileImage;
  int resendOtpCount = 0;

  //final String userType;

  // Stepper
  int currentStep = 0;
  late List<bool> stepCompleted;

  List<String> get stepLabels => UserUtilities().registrationUserType == UserTypeEnum.student.name
      ? [
          'personal_information_stepper'.tr(),
          'login_information_stepper'.tr(),
          'education_information_stepper'.tr(),
          'confirm_account_stepper'.tr(),
        ]
      : [
          'personal_information_stepper'.tr(),
          'login_information_stepper'.tr(),
          'confirm_account_stepper'.tr(),
        ];


  List<String> get separateChildStepLabels =>[
    'general_information'.tr(),
    'login_information_stepper'.tr(),
    'confirm_account_stepper'.tr(),
  ];

  Timer? _debounce;

  @override
  Future<void> close() {
    birthDate.dispose();
    fullName.dispose();
    phoneNumber.dispose();
    email.dispose();
    password.dispose();
    confirmPassword.dispose();
    _debounce?.cancel();
    UserUtilities().registrationGoogleUser = null;
    UserUtilities().registrationAppleUser = null;
    return super.close();
  }

  // ==================== STEP 0: Personal Info ====================

  void changeGender(String type) {
    gender = type.toUpperCase();
    emit(RegisterStates.successRegister(gender));
  }

  Future<void> pickDate(BuildContext context, int margin) async {
    final selected = await showDatePicker(
      context: context,
      firstDate: DateTime(DateTime.now().year - 100),
      lastDate: DateTime(DateTime.now().year - margin, DateTime.now().month, DateTime.now().day),
      initialEntryMode: DatePickerEntryMode.calendarOnly,
    );

    if (selected != null) {
      birthDate.text = selected.toString().split(" ")[0];
      _clearErrorsFor("date_of_birth");
      emit(const RegisterStates.loaded());
    }
  }

  void onNameChanged(String value) {
    if (value.trim().isEmpty) return;

    if (NameValidator.isValid(value)) {
      _clearErrorsFor("name");
    }
  }

  Future<void> validatePersonalInfoForRegistration() async {
    emit(const RegisterStates.loading());

    // Local validation first
    final validationResult = _validatePersonalInfoUseCase.execute(
      fullName: fullName.text,
      birthDate: birthDate.text,
      gender: gender,
    );

    if (!validationResult.isValid) {
      emit(RegisterStates.validationErrors(errors: validationResult.errors));
      return;
    }

    // Update request body with validated data
    registerRequestBody.firstName = validationResult.requestBody!.firstName;
    registerRequestBody.lastName = validationResult.requestBody!.lastName;
    registerRequestBody.username = validationResult.requestBody!.username;
    registerRequestBody.userType = validationResult.requestBody!.userType;
    registerRequestBody.gender = validationResult.requestBody!.gender;
    registerRequestBody.dateOfBirth = validationResult.requestBody!.dateOfBirth;

    // Make API call
    final response = await _repo.registration(registerRequestBody);

    response.when(
      success: (_) {
        stepCompleted[currentStep] = true;
        currentStep = 1;
        emit(const RegisterStates.loaded());
      },
      failure: (error) {
        // Check for backend validation errors
        if (error.validations != null) {
          final step0Fields = ['firstName', 'lastName', 'username', 'gender', 'dateOfBirth'];
          final hasStep0Errors = error.validations!.keys.any((key) => step0Fields.contains(key));

          if (hasStep0Errors) {
            emit(RegisterStates.error(message: error.errorMessage ?? "", fieldErrors: error.validations));
            return;
          }
        }

        // No step 0 errors, proceed to next step
        stepCompleted[currentStep] = true;
        currentStep = 1;
        emit(const RegisterStates.loaded());
      },
    );
  }

  // ==================== STEP 1: Login Info ====================

  void validateEmailOnBlur() {
    final errors = EmailValidator.validate(email.text, isOptional: true);

    if (errors.isNotEmpty) {
      // Get current errors and add only email errors
      final currentErrors = state is ValidationErrors
          ? (state as ValidationErrors).errors.where((e) => !e.contains("email")).toList()
          : <String>[];
      currentErrors.addAll(errors);
      emit(RegisterStates.validationErrors(errors: currentErrors));
    } else {
      _clearErrorsFor("email");
    }
  }

  void clearEmailErrors() {
    _clearErrorsFor("email");
  }

  void onPasswordChanged(String value) {
    final errors = PasswordValidator.validate(value);

    if (errors.isNotEmpty) {
      emit(RegisterStates.validationErrors(errors: errors));
    } else {
      _clearErrorsFor("password");
      if (state is! Loading) {
        emit(const RegisterStates.loaded());
      }
    }
  }

  void validateConfirmPasswordOnBlur() {
    final error = PasswordValidator.validateConfirmPassword(password.text, confirmPassword.text);

    if (error != null) {
      // Get current errors and add only confirm password errors
      final currentErrors = state is ValidationErrors
          ? (state as ValidationErrors).errors
                .where((e) => !e.contains("confirm_password") && !e.contains("identical"))
                .toList()
          : <String>[];
      currentErrors.add(error);
      emit(RegisterStates.validationErrors(errors: currentErrors));
    } else {
      _clearErrorsFor("confirm_password");
      _clearErrorsFor("identical"); // Also clear "identical_pass" error
    }
  }

  void clearConfirmPasswordErrors() {
    _clearErrorsFor("confirm_password");
    _clearErrorsFor("identical");
    // Emit loaded state to trigger UI rebuild
    if (state is ValidationErrors) {
      final currentErrors = (state as ValidationErrors).errors;
      final hasOtherErrors = currentErrors.any(
        (e) => !e.contains("confirm_password") && !e.contains("identical"),
      );

      if (!hasOtherErrors) {
        emit(const RegisterStates.loaded());
      }
    }
  }

  void onTermsChanged(bool value) {
    isTermsAccepted = value;
    if (value) _clearErrorsFor("should_accept_term");
  }

  Map<String, bool> getPasswordValidationStatus() {
    return PasswordValidator.getValidationStatus(password.text);
  }

  String? validateConfirmPassword() {
    return PasswordValidator.validateConfirmPassword(password.text, confirmPassword.text);
  }

  Future<void> validateLoginInfo() async {
    emit(const RegisterStates.loading());

    // Local validation first
    final validationResult = _validateLoginInfoUseCase.execute(
      phoneNumber: phoneNumber.text,
      email: email.text,
      password: password.text,
      confirmPassword: confirmPassword.text,
      isTermsAccepted: isTermsAccepted,
      isSocialRegister: isSocialRegister,
    );

    if (!validationResult.isValid) {
      emit(RegisterStates.validationErrors(errors: validationResult.errors));
      return;
    }

    // Update request body with validated data
    registerRequestBody.phoneNumber = validationResult.data!['phoneNumber'];
    registerRequestBody.email = validationResult.data!['email']!.isNotEmpty
        ? validationResult.data!['email']
        : null;
    registerRequestBody.password = isSocialRegister ? null : validationResult.data!['password'];

    // Make API call
    final response = await _repo.registration(registerRequestBody);

    response.when(
      success: (data) async {
        stepCompleted[currentStep] = true;
        final isStudent = registerRequestBody.userType == UserTypeEnum.student.name;
        if (!isStudent) {
          // Parent: save login data and advance to OTP/confirmation (step 2)
          await UserUtilities().saveLogin(data!);
        }
        // Student → step 2 = education info
        // Parent  → step 2 = OTP/confirmation
        currentStep = 2;
        emit(const RegisterStates.loaded());
      },
      failure: (error) {
        if (error.validations != null && error.validations!.isNotEmpty) {
          final step1Fields = ['phoneNumber', 'email', 'password'];
          final hasStep1Errors = error.validations!.keys.any((key) => step1Fields.contains(key));

          if (hasStep1Errors) {
            // Errors belong to current step — stay here and show them
            List<String> validationMessages = [];
            error.validations!.forEach((field, messages) {
              if (step1Fields.contains(field)) {
                validationMessages.addAll(messages);
              }
            });
            emit(
              RegisterStates.error(message: validationMessages.join('\n'), fieldErrors: error.validations),
            );
            return;
          }

          // Only for students: if the server error is about education fields
          // (step 2), the current step data is fine — advance to education step.
          final isStudent = registerRequestBody.userType == UserTypeEnum.student.name;
          if (isStudent) {
            final step2Fields = ['gradeId', 'educationTypeId'];
            final hasStep2Errors = error.validations!.keys.any((key) => step2Fields.contains(key));
            if (hasStep2Errors) {
              stepCompleted[currentStep] = true;
              currentStep = 2;
              emit(const RegisterStates.loaded());
              return;
            }
          }
        }
        emit(RegisterStates.error(message: error.errorMessage ?? ""));
      },
    );
  }

  // ==================== STEP 2: Education Info ====================

  void validateEducationInfo({
    String? educationTypeId,
    String? gradeId,
    String? divisionId,
    required bool hasDivision,
  }) {
    emit(const RegisterStates.loading());
    // Local validation
    final validationResult = _validateEducationInfoUseCase.execute(
      educationTypeId: educationTypeId,
      gradeId: gradeId,
      divisionId: divisionId,
      hasDivision: hasDivision,
    );

    if (!validationResult.isValid) {
      emit(RegisterStates.validationErrors(errors: validationResult.errors));
      return;
    }

    // Update request body
    registerRequestBody.gradeId = validationResult.data!['gradeId'];
    registerRequestBody.educationTypeId = validationResult.data!['educationTypeId'];
    registerRequestBody.divisionId = validationResult.data!['divisionId'];

    stepCompleted[currentStep] = true;
    emit(const RegisterStates.loaded());

    // Final registration
    _register();
  }

  void validateEducationType({
    String? educationTypeId,
    String? gradeId,
    String? divisionId,
    bool hasDivision = false,
  }) {
    emit(const RegisterStates.loading());

    // Local validation
    final validationResult = _validateEducationInfoUseCase.execute(
      educationTypeId: educationTypeId,
      gradeId: gradeId,
      divisionId: divisionId,
      hasDivision: hasDivision,
    );

    if (!validationResult.isValid) {
      emit(RegisterStates.validationErrors(errors: validationResult.errors));
      return;
    }

    emit(const RegisterStates.loaded());
  }

  void validateGrade({
    String? gradeId,
    String? educationTypeId,
    String? divisionId,
    bool hasDivision = false,
  }) {
    emit(const RegisterStates.loading());

    // Local validation
    final validationResult = _validateEducationInfoUseCase.execute(
      gradeId: gradeId,
      educationTypeId: educationTypeId,
      divisionId: divisionId,
      hasDivision: hasDivision,
    );

    if (!validationResult.isValid) {
      emit(RegisterStates.validationErrors(errors: validationResult.errors));
      return;
    }

    emit(const RegisterStates.loaded());
  }

  void validateDivision({
    String? gradeId,
    String? educationTypeId,
    String? divisionId,
    bool hasDivision = true,
  }) {
    emit(const RegisterStates.loading());

    // Local validation
    final validationResult = _validateEducationInfoUseCase.execute(
      gradeId: gradeId,
      educationTypeId: educationTypeId,
      divisionId: divisionId,
      hasDivision: hasDivision,
    );

    if (!validationResult.isValid) {
      emit(RegisterStates.validationErrors(errors: validationResult.errors));
      return;
    }

    emit(const RegisterStates.loaded());
  }

  Future<void> _register() async {
    emit(const RegisterStates.loading());
    final response = await _repo.registration(registerRequestBody);

    response.when(
      success: (data) async {
        await UserUtilities().saveLogin(data!);
        // Student: step 3 = OTP/confirmation
        currentStep = 3;
        emit(const RegisterStates.loaded());
      },
      failure: (error) {
        emit(RegisterStates.error(message: error.errorMessage ?? ""));
      },
    );
  }

  // ==================== STEP 3: OTP Verification ====================

  Future<void> verifyOTP(String otp) async {
    emit(const RegisterStates.loading());

    final response = await _repo.verifyAccount(
      VerifyOtpRequestBody(otpCode: otp, phoneNumber: phoneNumber.text),
    );

    response.when(
      success: (data) {
        emit(RegisterStates.successRegister(data));
      },
      failure: (error) {
        emit(RegisterStates.error(message: error.errorMessage ?? ""));
      },
    );
  }

  Future<void> resendOtp() async {
    emit(const RegisterStates.loading());

    try {
      final response = await _repo.resendPhoneOtp(
        ResentOTPModel(
          phoneNumber: phoneNumber.text,
          userId: UserUtilities().loginData!.userData.identityUserId,
        ),
      );

      response.when(
        success: (_) {
          resendOtpCount++;
          emit(const RegisterStates.loaded());
        },
        failure: (error) {
          emit(RegisterStates.error(message: error.errorMessage ?? ""));
        },
      );
    } catch (e) {
      emit(RegisterStates.error(message: e.toString()));
    }
  }

  bool get canSkipOtp => resendOtpCount >= 3;


  void skipOtpVerification() {
    emit(RegisterStates.successRegister(UserUtilities().loginData));
  }

  // ==================== Helpers ====================

  void changeStep(int step) {
    emit(const RegisterStates.loading());
    currentStep = step;
    emit(const RegisterStates.loaded());
  }

  void resetState() {
    emit(const RegisterStates.initial());
  }

  void _clearErrorsFor(String errorPrefix) {
    if (state is ValidationErrors) {
      final currentErrors = (state as ValidationErrors).errors;
      final newErrors = currentErrors.where((e) => !e.contains(errorPrefix)).toList();

      if (newErrors.isEmpty) {
        emit(const RegisterStates.loaded());
      } else {
        emit(RegisterStates.validationErrors(errors: newErrors));
      }
    }
  }

  void validatePhoneOnBlur() {
    final errors = PhoneValidator.validate(phoneNumber.text);

    if (errors.isNotEmpty) {
      // Get current errors and add only phone errors
      final currentErrors = state is ValidationErrors
          ? (state as ValidationErrors).errors.where((e) => !e.contains("phone")).toList()
          : <String>[];
      currentErrors.addAll(errors);
      emit(RegisterStates.validationErrors(errors: currentErrors));
    } else {
      _clearErrorsFor("phone");
    }
  }

  void clearPhoneErrors() {
    _clearErrorsFor("phone");
  }

  /////////////////////for edit /////////
  Future<void> editPersonalInfo({XFile? photo, String? educationTypeId, String? gradeId, String? divisionId, String? govId, String? dirId, String? schoolId, String? schoolName, bool? hasDivision,}) async {
    emit(const RegisterStates.loading());

    // Local validation first
    final validationResult = _validatePersonalInfoUseCase.execute(
      fullName: fullName.text,
      birthDate: birthDate.text,
      gender: gender,
    );

    if (!validationResult.isValid) {
      emit(RegisterStates.validationErrors(errors: validationResult.errors));
      return;
    }
    // Make API call
    final response = await _repo.updateProfile(
      json: {
        'firstName': fullName.text.split(" ").first,
        'lastName': fullName.text.split(" ").last,
        'dateOfBirth': birthDate.text,
        'gender': gender,
        if (educationTypeId != null && educationTypeId.isNotEmpty) "educationTypeId": educationTypeId,
        if (gradeId != null && gradeId.isNotEmpty) "gradeId": gradeId,
        if (govId != null && govId.isNotEmpty) "govId": govId,
        if (dirId != null && dirId.isNotEmpty) "dirId": dirId,
        if (schoolId != null && schoolId != "-1" && schoolId.isNotEmpty) "schoolId": schoolId,
        if (schoolName != null && schoolName.isNotEmpty) "newSchoolName": schoolName,
        if (hasDivision == true && divisionId != null && divisionId.isNotEmpty) "divisionId": divisionId,
      },
      avatarFile: photo,
    );

    response.when(
      success: (result) {
        UserUtilities().userDataForActiveAccount = result!;

        emit(RegisterStates.successUpdate(result));
      },
      failure: (error) {
        // Check for backend validation errors
        if (error.validations != null) {
          final step0Fields = ['firstName', 'lastName', 'username', 'gender', 'dateOfBirth'];
          final hasStep0Errors = error.validations!.keys.any((key) => step0Fields.contains(key));

          if (hasStep0Errors) {
            emit(RegisterStates.error(message: error.errorMessage ?? "", fieldErrors: error.validations));
            return;
          }
        }

        emit(RegisterStates.error(message: error.errorMessage ?? ""));
      },
    );
  }

  Future<void> editEducationalInfo({
    String? educationTypeId,
    String? gradeId,
    String? divisionId,
    String? govId,
    String? dirId,
    String? schoolId,
    String? schoolName,
    required bool hasDivision,
  }) async {
    emit(const RegisterStates.loading());
    final isTeacher = UserUtilities().userDataForActiveAccount?.userType == UserTypeEnum.teacher.name;

    final errors = <String>[];

    if (!isTeacher) {
      // Local validation
      final validationResult = _validateEducationInfoUseCase.execute(
        educationTypeId: educationTypeId,
        gradeId: gradeId,
        divisionId: divisionId,
        hasDivision: hasDivision,
      );

      if (!validationResult.isValid) {
        errors.addAll(validationResult.errors);
      }
    }

    // Directorate and school are required for both roles. Collected alongside
    // the student-only checks rather than short-circuiting, so a save that is
    // missing several fields reports all of them at once.
    if (dirId == null || dirId.isEmpty) {
      errors.add("directorate_required");
    }
    if (schoolId == null || schoolId.isEmpty) {
      errors.add("school_required");
    } else if (schoolId == "-1" && (schoolName == null || schoolName.trim().isEmpty)) {
      // "Other" was picked but no name typed, so there is no school either way.
      errors.add("school_required");
    }

    if (errors.isNotEmpty) {
      emit(RegisterStates.validationErrors(errors: errors));
      return;
    }

    // Saved state, used to tell "was never set" from "the user just cleared it".
    // Only the latter needs transmitting: an omitted key reads as "leave
    // unchanged" server-side, which is why clearing the directorate and school
    // never stuck — changing the governorate resets them in the UI, but only
    // govId went out and the stale pair came straight back on the next load.
    final saved = UserUtilities().userDataForActiveAccount;

    var json = {
      if (!isTeacher && educationTypeId != null && educationTypeId.isNotEmpty) "educationTypeId": educationTypeId,
      if (!isTeacher && gradeId != null && gradeId.isNotEmpty) "gradeId": gradeId,
      // govId is never cleared — the picker offers no way to unset it.
      if (govId != null && govId.isNotEmpty) "govId": govId,
      if (dirId != null && dirId.isNotEmpty)
        "dirId": dirId
      else if ((saved?.dirId ?? '').isNotEmpty)
        "dirId": "",
      // Deliberately NOT cleared the way dirId/schoolId are: switching from an
      // "Other" school to a real one would send an empty value on a flow that
      // works today, and the API rejected empty values the last time we tried.
      // The cost is a stale pending-review name server-side; revisit once the
      // backend accepts nullable here.
      if (schoolName != null && schoolName.isNotEmpty) "newSchoolName": schoolName,
    };
    if (!isTeacher && hasDivision && divisionId != null && divisionId.isNotEmpty) {
      json.addAll({"divisionId": divisionId});
    }
    if (schoolId != null && schoolId != "-1" && schoolId.isNotEmpty) {
      json.addAll({"schoolId": schoolId});
    } else if (schoolId != "-1" && (saved?.schoolId ?? '').isNotEmpty) {
      // Had a school, has none now. "-1" is excluded because it is the "Other"
      // sentinel, where there is no schoolId and the name rides in
      // newSchoolName instead.
      json.addAll({"schoolId": ""});
    }
    final response = await _repo.updateProfile(json: json);
    response.when(
      success: (result) {
        UserUtilities().userDataForActiveAccount = result!;
        emit(RegisterStates.successUpdate(result));
      },
      failure: (error) {
        emit(RegisterStates.error(message: error.errorMessage ?? ""));
      },
    );
  }

  /////////////// create child validate

  Future<void> registerForChild({
    String? educationTypeId,
    String? gradeId,
    String? divisionId,
    required bool hasDivision,
  }) async {
    emit(const RegisterStates.loading());

    // Personal validation
    final personalValidation = _validatePersonalInfoUseCase.execute(
      fullName: fullName.text,
      birthDate: birthDate.text,
      gender: gender,
    );

    // Education validation
    final educationValidation = _validateEducationInfoUseCase.execute(
      educationTypeId: educationTypeId,
      gradeId: gradeId,
      divisionId: divisionId,
      hasDivision: hasDivision,
    );

    // Merge errors without duplicates
    final errors = {...personalValidation.errors, ...educationValidation.errors}.toList();

    // Validate
    if (errors.isNotEmpty) {
      emit(RegisterStates.validationErrors(errors: errors));
      return;
    } else {
      final response = await _repo.createDependentChild({
        "firstName": fullName.text.split(" ").first,
        "lastName": fullName.text.split(" ")[1],
        "gender": gender,
        "dateOfBirth": birthDate.text,
        'gradeId': gradeId,
        'educationTypeId': educationTypeId,
        'divisionId': divisionId,
      });
      response.when(
        success: (result) {
          emit(RegisterStates.successAddChild(result));
        },
        failure: (error) {
          emit(RegisterStates.error(message: error.errorMessage ?? ""));
        },
      );
      return;
    }
  }


  Future<void> separateChild(String studentId) async {
    emit(const RegisterStates.loading());

    // Local validation first
    final validationResult = _validateLoginInfoUseCase.execute(
      phoneNumber: phoneNumber.text,
      email: email.text,
      password: password.text,
      confirmPassword: confirmPassword.text,
      isTermsAccepted: isTermsAccepted,
    );

    if (!validationResult.isValid) {
      emit(RegisterStates.validationErrors(errors: validationResult.errors));
      return;
    }

    final response = await _repo.separateChild(studentId, SeparateChildRequest(
      phoneNumber: phoneNumber.text,
      email: email.text,
      password: password.text,
    ));

    response.when(
      success: (data) async {
        stepCompleted[currentStep] = true;

        currentStep = 2;
        emit(const RegisterStates.loaded());
      },
      failure: (error) {
        if (error.validations != null && error.validations!.isNotEmpty) {
          final step1Fields = ['phoneNumber', 'email', 'password'];
          final hasStep1Errors = error.validations!.keys.any((key) => step1Fields.contains(key));

          if (hasStep1Errors) {
            // Errors belong to current step — stay here and show them
            List<String> validationMessages = [];
            error.validations!.forEach((field, messages) {
              if (step1Fields.contains(field)) {
                validationMessages.addAll(messages);
              }
            });
            emit(
              RegisterStates.error(message: validationMessages.join('\n'), fieldErrors: error.validations),
            );
            return;
          }

        }
        emit(RegisterStates.error(message: error.errorMessage ?? ""));
      },
    );
  }
}
