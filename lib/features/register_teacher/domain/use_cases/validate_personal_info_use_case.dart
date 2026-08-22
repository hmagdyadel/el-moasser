// import 'package:el_moasser_app/core/helpers/user_utilities.dart';
//
// import '../validators/name_validator.dart';
// import '../../data/models/register_request_body.dart';
//
 import 'package:el_moasser_app/core/constants/app_enums.dart';

import '../../../../core/validators/name_validator.dart';

class ValidatePersonalInfoUseCase {
   ValidatePersonalInfoUseCase();

  ({bool isValid, List<String> errors, Map<String,dynamic>? requestBody}) execute({
    required String fullName,
    required String birthDate,
    required String gender,
  }) {
    // Validate locally first
    final errors = <String>[];

    errors.addAll(NameValidator.validate(fullName));

    if (birthDate.isEmpty) {
      errors.add("date_of_birth_hint");
    }

    if (errors.isNotEmpty) {
      return (isValid: false, errors: errors, requestBody: null);
    }

    // Build request body
    final nameData = NameValidator.splitName(fullName);
    final requestBody={
      "firstName": nameData['firstName'],
      "lastName": nameData['lastName'],
      "username": nameData['username'],
      "userType": UserTypeEnum.teacher.name,
      "gender": gender.toLowerCase(),
      "dateOfBirth": birthDate,
    };

    return (isValid: true, errors: [], requestBody: requestBody);
  }
 }