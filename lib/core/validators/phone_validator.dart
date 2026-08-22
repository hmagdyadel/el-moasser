class PhoneValidator {
  static final phoneInputRegex = RegExp(r'[0-9]');
  static final phoneFormatRegex = RegExp(r'^(010|011|012|015)\d{8}$');

  static List<String> validate(String phone) {
    final errors = <String>[];

    if (phone.isEmpty) {
      errors.add("phone_hint");
      return errors;
    }

    if (!phoneFormatRegex.hasMatch(phone)) {
      errors.add("phone_hint_error");
    }

    return errors;
  }

  static bool isValid(String phone) {
    return phoneFormatRegex.hasMatch(phone);
  }
}