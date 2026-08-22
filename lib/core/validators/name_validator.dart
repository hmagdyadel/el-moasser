class NameValidator {
  static final nameInputRegex = RegExp(r'[a-zA-Z\u0621-\u064A\u0660-\u0669 ]');

  static List<String> validate(String fullName) {
    final errors = <String>[];

    if (fullName.trim().isEmpty) {
      errors.add("name_hint");
      return errors;
    }

    final nameParts = fullName.trim().split(RegExp(r'\s+'));

    if (nameParts.length < 2) {
      errors.add("name_must_be_first_and_last");
    } else if (nameParts.any((part) => part.length < 2)) {
      errors.add("name_parts_too_short");
    }

    return errors;
  }

  static bool isValid(String fullName) {
    return validate(fullName).isEmpty;
  }

  static Map<String, String> splitName(String fullName) {
    final nameParts = fullName.trim().split(RegExp(r'\s+'));
    return {
      'firstName': nameParts.first,
      'lastName': nameParts.length > 1 ? nameParts.sublist(1).join(' ') : '',
      'username': fullName.toLowerCase().replaceAll(RegExp(r'\s+'), ''),
    };
  }
}