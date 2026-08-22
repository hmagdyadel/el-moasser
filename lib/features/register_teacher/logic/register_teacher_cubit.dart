
 import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/features/register/data/models/register_request_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import '../../../core/helpers/user_utilities.dart';
import '../../../core/networking/api_result.dart';
import '../../../core/validators/name_validator.dart';
import '../../../core/validators/password_validator.dart';
import '../../../core/validators/phone_validator.dart';
import '../../../core/constants/app_enums.dart';
import '../../register/data/models/resend_otp.dart';
import '../../register/data/models/verify_otp.dart';
import '../../register_teacher/domain/use_cases/validate_login_info_use_case.dart';
import '../data/repos/register_teacher_repo.dart';
import '../domain/use_cases/validate_personal_info_use_case.dart';
import 'register_teacher_state.dart';

 class RegisterTeacherCubit extends Cubit<RegisterTeacherState> {
   final RegisterTeacherRepo _repo;

   RegisterRequestBody registerRequestBody = RegisterRequestBody();


//   // Use Cases
   late final ValidatePersonalInfoUseCase _validatePersonalInfoUseCase=ValidatePersonalInfoUseCase();
   late final ValidateLoginInfoUseCase _validateLoginInfoUseCase=ValidateLoginInfoUseCase();
//   late final ValidateEducationInfoUseCase _validateEducationInfoUseCase;

//
    RegisterTeacherCubit(this._repo) : super(const RegisterTeacherState.initial()) {
//     _validateEducationInfoUseCase = ValidateEducationInfoUseCase();
     gender = GenderTypeEnum.male.name;
     stepCompleted = List.generate(3, (_) => false);
   }
//
//   // Controllers
   final birthDate = TextEditingController();
   final fullName = TextEditingController();
   XFile ?profileImage;
   final phoneNumber = TextEditingController();
   final email = TextEditingController();
   final password = TextEditingController();
  final confirmPassword = TextEditingController();
//
//   // Form data
   String gender='';
   bool isTermsAccepted = false;
   int resendOtpCount = 0;
//   int resendOtpCount = 0;
//
//   //final String userType;
//
//   // Stepper
   int currentStep = 0;
   late List<bool> stepCompleted;
//
  List<String> get stepLabels => [
          'personal_information_stepper'.tr(),
          'login_information_stepper'.tr(),
          'confirm_account_stepper'.tr(),
        ];
//
//
//   List<String> get separateChildStepLabels =>[
//     'general_information'.tr(),
//     'login_information_stepper'.tr(),
//     'confirm_account_stepper'.tr(),
//   ];
//
//   Timer? _debounce;
//
   @override
   Future<void> close() {
     birthDate.dispose();
     fullName.dispose();
//     phoneNumber.dispose();
//     email.dispose();
//     password.dispose();
//     confirmPassword.dispose();
//     _debounce?.cancel();
     return super.close();
   }
//
//   // ==================== STEP 0: Personal Info ====================
//
  void changeGender(String type) {
    gender = type;
    emit(RegisterTeacherState.loaded(data: gender));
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
      emit( RegisterTeacherState.loaded(  data:birthDate.text));
    }
  }

  void onNameChanged(String value) {
    if (value.trim().isEmpty) return;

    if (NameValidator.isValid(value)) {
      _clearErrorsFor("name");
    }
  }

  Future<void> validatePersonalInfoForRegistration() async {
    emit(const RegisterTeacherState.loading());

    // Local validation first
    final validationResult = _validatePersonalInfoUseCase.execute(
      fullName: fullName.text,
      birthDate: birthDate.text,
      gender: gender,
    );

    if (!validationResult.isValid) {
      emit(RegisterTeacherState.validationErrors(errors: validationResult.errors));
      return;
    }

    registerRequestBody=RegisterRequestBody.fromJson(validationResult.requestBody!);
     final response = await _repo.registration(registerRequestBody);

    response.when(
      success: (_) {
        stepCompleted[currentStep] = true;
        currentStep = 1;
        emit( RegisterTeacherState.loaded(data:currentStep));
      },
      failure: (error) {
        // Check for backend validation errors
        if (error.validations != null) {
          final step0Fields = ['firstName', 'lastName', 'username', 'gender', 'dateOfBirth'];
          final hasStep0Errors = error.validations!.keys.any((key) => step0Fields.contains(key));

          if (hasStep0Errors) {
            emit(RegisterTeacherState.error(message: error.errorMessage ?? "", fieldErrors: error.validations));
            return;
          }
        }

        // No step 0 errors, proceed to next step
        stepCompleted[currentStep] = true;
        currentStep = 1;
        emit( RegisterTeacherState.loaded(data:currentStep));
      },
    );
  }
//
//   // ==================== STEP 1: Login Info ====================
//
//   void validateEmailOnBlur() {
//     final errors = EmailValidator.validate(email.text, isOptional: true);
//
//     if (errors.isNotEmpty) {
//       // Get current errors and add only email errors
//       final currentErrors = state is ValidationErrors
//           ? (state as ValidationErrors).errors.where((e) => !e.contains("email")).toList()
//           : <String>[];
//       currentErrors.addAll(errors);
//       emit(RegisterStates.validationErrors(errors: currentErrors));
//     } else {
//       _clearErrorsFor("email");
//     }
//   }
//
  void clearEmailErrors() {
    _clearErrorsFor("email");
  }
//
  void onPasswordChanged(String value) {
    final errors = PasswordValidator.validate(value);

    if (errors.isNotEmpty) {
      emit(RegisterTeacherState.validationErrors(errors: errors));
    } else {
      _clearErrorsFor("password");
      if (state is! Loading) {
        emit( RegisterTeacherState.loaded());
      }
    }
  }
//
//   void validateConfirmPasswordOnBlur() {
//     final error = PasswordValidator.validateConfirmPassword(password.text, confirmPassword.text);
//
//     if (error != null) {
//       // Get current errors and add only confirm password errors
//       final currentErrors = state is ValidationErrors
//           ? (state as ValidationErrors).errors
//                 .where((e) => !e.contains("confirm_password") && !e.contains("identical"))
//                 .toList()
//           : <String>[];
//       currentErrors.add(error);
//       emit(RegisterStates.validationErrors(errors: currentErrors));
//     } else {
//       _clearErrorsFor("confirm_password");
//       _clearErrorsFor("identical"); // Also clear "identical_pass" error
//     }
//   }
//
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
        emit( RegisterTeacherState.loaded());
      }
    }
  }

  void onTermsChanged(bool value) {
    isTermsAccepted = value;
    if (value) {
      _clearErrorsFor("should_accept_term");
    }
  }
//
  Map<String, bool> getPasswordValidationStatus() {
    return PasswordValidator.getValidationStatus(password.text);
  }
//
//   String? validateConfirmPassword() {
//     return PasswordValidator.validateConfirmPassword(password.text, confirmPassword.text);
//   }
//


  Future<void> validateLoginInfo() async {
    emit(const RegisterTeacherState.loading());

    // Local validation first
    final validationResult = _validateLoginInfoUseCase.execute(
      phoneNumber: phoneNumber.text,
      email: email.text,
      password: password.text,
      confirmPassword: confirmPassword.text,
      isTermsAccepted: isTermsAccepted,
    );

    if (!validationResult.isValid) {
      emit(RegisterTeacherState.validationErrors(errors: validationResult.errors));
      return;
    }

    // Update request body with validated data
    registerRequestBody.phoneNumber = validationResult.data!['phoneNumber'];
    registerRequestBody.email = validationResult.data!['email']!.isNotEmpty
        ? validationResult.data!['email']
        : null;
    registerRequestBody.password = validationResult.data!['password'];

    // Make API call
    final response = await _repo.registration(registerRequestBody);

    response.when(
      success: (data) async {
        stepCompleted[currentStep] = true;
        UserUtilities().saveLogin(data!);
        currentStep= 2;
        emit( RegisterTeacherState.loaded(data:currentStep));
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
              RegisterTeacherState.error(message: validationMessages.join('\n'), fieldErrors: error.validations),
            );
            return;
          }


        }
        emit(RegisterTeacherState.error(message: error.errorMessage ?? ""));
      },
    );
  }
//
//   // ==================== STEP 2: Education Info ====================
//
//   void validateEducationInfo({
//     String? educationTypeId,
//     String? gradeId,
//     String? divisionId,
//     required bool hasDivision,
//   }) {
//     emit(const RegisterStates.loading());
//     // Local validation
//     final validationResult = _validateEducationInfoUseCase.execute(
//       educationTypeId: educationTypeId,
//       gradeId: gradeId,
//       divisionId: divisionId,
//       hasDivision: hasDivision,
//     );
//
//     if (!validationResult.isValid) {
//       emit(RegisterStates.validationErrors(errors: validationResult.errors));
//       return;
//     }
//
//     // Update request body
//     registerRequestBody.gradeId = validationResult.data!['gradeId'];
//     registerRequestBody.educationTypeId = validationResult.data!['educationTypeId'];
//     registerRequestBody.divisionId = validationResult.data!['divisionId'];
//
//     stepCompleted[currentStep] = true;
//     emit(const RegisterStates.loaded());
//
//     // Final registration
//     _register();
//   }
//
//   void validateEducationType({
//     String? educationTypeId,
//     String? gradeId,
//     String? divisionId,
//     bool hasDivision = false,
//   }) {
//     emit(const RegisterStates.loading());
//
//     // Local validation
//     final validationResult = _validateEducationInfoUseCase.execute(
//       educationTypeId: educationTypeId,
//       gradeId: gradeId,
//       divisionId: divisionId,
//       hasDivision: hasDivision,
//     );
//
//     if (!validationResult.isValid) {
//       emit(RegisterStates.validationErrors(errors: validationResult.errors));
//       return;
//     }
//
//     emit(const RegisterStates.loaded());
//   }
//
//   void validateGrade({
//     String? gradeId,
//     String? educationTypeId,
//     String? divisionId,
//     bool hasDivision = false,
//   }) {
//     emit(const RegisterStates.loading());
//
//     // Local validation
//     final validationResult = _validateEducationInfoUseCase.execute(
//       gradeId: gradeId,
//       educationTypeId: educationTypeId,
//       divisionId: divisionId,
//       hasDivision: hasDivision,
//     );
//
//     if (!validationResult.isValid) {
//       emit(RegisterStates.validationErrors(errors: validationResult.errors));
//       return;
//     }
//
//     emit(const RegisterStates.loaded());
//   }
//
//   void validateDivision({
//     String? gradeId,
//     String? educationTypeId,
//     String? divisionId,
//     bool hasDivision = true,
//   }) {
//     emit(const RegisterStates.loading());
//
//     // Local validation
//     final validationResult = _validateEducationInfoUseCase.execute(
//       gradeId: gradeId,
//       educationTypeId: educationTypeId,
//       divisionId: divisionId,
//       hasDivision: hasDivision,
//     );
//
//     if (!validationResult.isValid) {
//       emit(RegisterStates.validationErrors(errors: validationResult.errors));
//       return;
//     }
//
//     emit(const RegisterStates.loaded());
//   }
//
//   Future<void> _register() async {
//     emit(const RegisterStates.loading());
//     final response = await _repo.registration(registerRequestBody);
//
//     response.when(
//       success: (data) async {
//         await UserUtilities().saveLogin(data!);
//         // Student: step 3 = OTP/confirmation
//         currentStep = 3;
//         emit(const RegisterStates.loaded());
//       },
//       failure: (error) {
//         emit(RegisterStates.error(message: error.errorMessage ?? ""));
//       },
//     );
//   }
//
//   // ==================== STEP 3: OTP Verification ====================
//
//   Future<void> verifyOTP(String otp) async {
//     emit(const RegisterStates.loading());
//
//     final response = await _repo.verifyAccount(
//       VerifyOtpRequestBody(otpCode: otp, phoneNumber: phoneNumber.text),
//     );
//
//     response.when(
//       success: (data) {
//         emit(RegisterStates.successRegister(data));
//       },
//       failure: (error) {
//         emit(RegisterStates.error(message: error.errorMessage ?? ""));
//       },
//     );
//   }
//
//   Future<void> resendOtp() async {
//     emit(const RegisterStates.loading());
//
//     try {
//       final response = await _repo.resendPhoneOtp(
//         ResentOTPModel(
//           phoneNumber: phoneNumber.text,
//           userId: UserUtilities().loginData!.userData.identityUserId,
//         ),
//       );
//
//       response.when(
//         success: (_) {
//           resendOtpCount++;
//           emit(const RegisterStates.loaded());
//         },
//         failure: (error) {
//           emit(RegisterStates.error(message: error.errorMessage ?? ""));
//         },
//       );
//     } catch (e) {
//       emit(RegisterStates.error(message: e.toString()));
//     }
//   }
//
//   bool get canSkipOtp => resendOtpCount >= 3;
//
//   void skipOtpVerification() {
//     emit(RegisterStates.successRegister(UserUtilities().loginData));
//   }
//
//   // ==================== Helpers ====================
//
  void changeStep(int step) {
    currentStep = step;
    emit( RegisterTeacherState.loaded(data:currentStep));
  }
//
//   void resetState() {
//     emit(const RegisterStates.initial());
//   }
//
  void _clearErrorsFor(String errorPrefix) {
    if (state is ValidationErrors) {
      final currentErrors = (state as ValidationErrors).errors;
      final newErrors = currentErrors.where((e) => !e.contains(errorPrefix)).toList();

      if (newErrors.isEmpty) {
        emit( RegisterTeacherState.loaded(data:newErrors));
      } else {
        emit(RegisterTeacherState.validationErrors(errors: newErrors));
      }
    }
  }
//
  void validatePhoneOnBlur() {
    final errors = PhoneValidator.validate(phoneNumber.text);

    if (errors.isNotEmpty) {
      // Get current errors and add only phone errors
      final currentErrors = state is ValidationErrors
          ? (state as ValidationErrors).errors.where((e) => !e.contains("phone")).toList()
          : <String>[];
      currentErrors.addAll(errors);
      emit(RegisterTeacherState.validationErrors(errors: currentErrors));
    } else {
      _clearErrorsFor("phone");
    }
  }
//
  void clearPhoneErrors() {
    _clearErrorsFor("phone");
  }
//
//   /////////////////////for edit /////////
//   Future<void> editPersonalInfo({
//     XFile? photo,
//     String? educationTypeId,
//     String? gradeId,
//     String? divisionId,
//     String? govId,
//     String? dirId,
//     String? schoolId,
//     String? schoolName,
//     bool? hasDivision,
//   }) async {
//     emit(const RegisterStates.loading());
//
//     // Local validation first
//     final validationResult = _validatePersonalInfoUseCase.execute(
//       fullName: fullName.text,
//       birthDate: birthDate.text,
//       gender: gender,
//     );
//
//     if (!validationResult.isValid) {
//       emit(RegisterStates.validationErrors(errors: validationResult.errors));
//       return;
//     }
//     // Make API call
//     final response = await _repo.updateProfile(
//       json: {
//         'firstName': fullName.text.split(" ").first,
//         'lastName': fullName.text.split(" ").last,
//         'dateOfBirth': birthDate.text,
//         'gender': gender,
//         "educationTypeId": ?educationTypeId,
//         "gradeId": ?gradeId,
//         "govId": ?govId,
//         "dirId": ?dirId,
//          if(schoolId!="-1")
//         "schoolId": ?schoolId,
//         if (schoolName != null && schoolName.isNotEmpty)
//           "newSchoolName": schoolName,
//         if (hasDivision == true && divisionId != null)
//           "divisionId": divisionId,
//       },
//       avatarFile: photo,
//     );
//
//     response.when(
//       success: (result) {
//         UserUtilities().userDataForActiveAccount = result!;
//
//         emit(RegisterStates.successUpdate(result));
//       },
//       failure: (error) {
//         // Check for backend validation errors
//         if (error.validations != null) {
//           final step0Fields = ['firstName', 'lastName', 'username', 'gender', 'dateOfBirth'];
//           final hasStep0Errors = error.validations!.keys.any((key) => step0Fields.contains(key));
//
//           if (hasStep0Errors) {
//             emit(RegisterStates.error(message: error.errorMessage ?? "", fieldErrors: error.validations));
//             return;
//           }
//         }
//
//         emit(RegisterStates.error(message: error.errorMessage ?? ""));
//       },
//     );
//   }
//
//   Future<void> editEducationalInfo({
//     String? educationTypeId,
//     String? gradeId,
//     String? divisionId,
//     String? govId,
//     String? dirId,
//     String? schoolId,
//     String? schoolName,
//     required bool hasDivision,
//   }) async {
//     emit(const RegisterStates.loading());
//     // Local validation
//     final validationResult = _validateEducationInfoUseCase.execute(
//       educationTypeId: educationTypeId,
//       gradeId: gradeId,
//       divisionId: divisionId,
//       hasDivision: hasDivision,
//     );
//
//     if (!validationResult.isValid) {
//       emit(RegisterStates.validationErrors(errors: validationResult.errors));
//       return;
//     }
//     var json = {
//       "educationTypeId": educationTypeId,
//       "gradeId": gradeId,
//       "govId": govId,
//       "dirId": dirId,
//     //  "schoolId": schoolId,
//       "newSchoolName": schoolName,
//     };
//     if (hasDivision) {
//       json.addAll({"divisionId": divisionId});
//     }
//     if (schoolId!="-1") {
//       json.addAll({"schoolId": schoolId});
//     }
//     final response = await _repo.updateProfile(json: json);
//     response.when(
//       success: (result) {
//         UserUtilities().userDataForActiveAccount = result!;
//         emit(RegisterStates.successUpdate(result));
//       },
//       failure: (error) {
//         emit(RegisterStates.error(message: error.errorMessage ?? ""));
//       },
//     );
//   }
//
//   /////////////// create child validate
//
//   Future<void> registerForChild({
//     String? educationTypeId,
//     String? gradeId,
//     String? divisionId,
//     required bool hasDivision,
//   }) async {
//     emit(const RegisterStates.loading());
//
//     // Personal validation
//     final personalValidation = _validatePersonalInfoUseCase.execute(
//       fullName: fullName.text,
//       birthDate: birthDate.text,
//       gender: gender,
//     );
//
//     // Education validation
//     final educationValidation = _validateEducationInfoUseCase.execute(
//       educationTypeId: educationTypeId,
//       gradeId: gradeId,
//       divisionId: divisionId,
//       hasDivision: hasDivision,
//     );
//
//     // Merge errors without duplicates
//     final errors = {...personalValidation.errors, ...educationValidation.errors}.toList();
//
//     // Validate
//     if (errors.isNotEmpty) {
//       emit(RegisterStates.validationErrors(errors: errors));
//       return;
//     } else {
//       final response = await _repo.createDependentChild({
//         "firstName": fullName.text.split(" ").first,
//         "lastName": fullName.text.split(" ")[1],
//         "gender": gender,
//         "dateOfBirth": birthDate.text,
//         'gradeId': gradeId,
//         'educationTypeId': educationTypeId,
//         'divisionId': divisionId,
//       });
//       response.when(
//         success: (result) {
//           emit(RegisterStates.successAddChild(result));
//         },
//         failure: (error) {
//           emit(RegisterStates.error(message: error.errorMessage ?? ""));
//         },
//       );
//       return;
//     }
//   }
//
//
//   Future<void> separateChild(String studentId) async {
//     emit(const RegisterStates.loading());
//
//     // Local validation first
//     final validationResult = _validateLoginInfoUseCase.execute(
//       phoneNumber: phoneNumber.text,
//       email: email.text,
//       password: password.text,
//       confirmPassword: confirmPassword.text,
//       isTermsAccepted: isTermsAccepted,
//     );
//
//     if (!validationResult.isValid) {
//       emit(RegisterStates.validationErrors(errors: validationResult.errors));
//       return;
//     }
//
//     final response = await _repo.separateChild(studentId, SeparateChildRequest(
//       phoneNumber: phoneNumber.text,
//       email: email.text,
//       password: password.text,
//     ));
//
//     response.when(
//       success: (data) async {
//         stepCompleted[currentStep] = true;
//
//         currentStep = 2;
//         emit(const RegisterStates.loaded());
//       },
//       failure: (error) {
//         if (error.validations != null && error.validations!.isNotEmpty) {
//           final step1Fields = ['phoneNumber', 'email', 'password'];
//           final hasStep1Errors = error.validations!.keys.any((key) => step1Fields.contains(key));
//
//           if (hasStep1Errors) {
//             // Errors belong to current step — stay here and show them
//             List<String> validationMessages = [];
//             error.validations!.forEach((field, messages) {
//               if (step1Fields.contains(field)) {
//                 validationMessages.addAll(messages);
//               }
//             });
//             emit(
//               RegisterStates.error(message: validationMessages.join('\n'), fieldErrors: error.validations),
//             );
//             return;
//           }
//
//         }
//         emit(RegisterStates.error(message: error.errorMessage ?? ""));
//       },
//     );
//   }


   Future<void> getImage(ImageSource imageSource) async {
     emit(const RegisterTeacherState.loading());

     final picker = ImagePicker();
     final picked = await picker.pickImage(source: imageSource);

     if (picked == null) {
       emit(const RegisterTeacherState.loaded());
       return;
     }



     // Print size before compression
     final beforeSize = await picked.length();
     debugPrint('📸 Original Image Size: ${(beforeSize / (1024 * 1024)).toStringAsFixed(2)} MB');

     // Compress until < 5MB
     const int maxSizeInBytes = 5 * 1024 * 1024;
     int quality = 95;

     while (await picked.length() > maxSizeInBytes && quality > 10) {
       // ✅ create a new temp file for each compression step
       final tempDir = await getTemporaryDirectory();
       final targetPath = p.join(
         tempDir.path,
         'compressed_${DateTime.now().millisecondsSinceEpoch}.jpg',
       );

       final compressed = await FlutterImageCompress.compressAndGetFile(
         picked.path,
         targetPath,
         quality: quality,
       );

       if (compressed == null) break;

       quality -= 10;
     }

     // Print size after compression
     final afterSize = await picked.length();
     debugPrint('✅ Compressed Image Size: ${(afterSize / (1024 * 1024)).toStringAsFixed(2)} MB');

     profileImage = picked;

     // Delay one frame to ensure overlay is gone
     WidgetsBinding.instance.addPostFrameCallback((_) {
       emit( RegisterTeacherState.loaded(data: profileImage?.length()));
     });
   }


   Future<void> verifyOTP(String otp) async {
     emit(const RegisterTeacherState.loading());

     final response = await _repo.verifyAccount(
       VerifyOtpRequestBody(otpCode: otp, phoneNumber: phoneNumber.text),
     );

     response.when(
       success: (data) {
         emit(RegisterTeacherState.successRegister(data));
       },
       failure: (error) {
         emit(RegisterTeacherState.error(message: error.errorMessage ?? ""));
       },
     );
   }

   Future<void> resendOtp() async {
     emit(const RegisterTeacherState.loading());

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
           emit(const RegisterTeacherState.loaded());
         },
         failure: (error) {
           emit(RegisterTeacherState.error(message: error.errorMessage ?? ""));
         },
       );
     } catch (e) {
       emit(RegisterTeacherState.error(message: e.toString()));
     }
   }

   bool get canSkipOtp => resendOtpCount >= 3;

   void skipOtpVerification() {
     emit(RegisterTeacherState.successRegister(UserUtilities().loginData));
   }
 }
