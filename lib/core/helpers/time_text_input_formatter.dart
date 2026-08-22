import 'package:flutter/services.dart';

class TimeTextInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    // Remove all non-digit characters
    String text = newValue.text.replaceAll(RegExp(r'[^0-9]'), '');
    
    if (text.length > 4) {
      text = text.substring(0, 4);
    }

    String formattedText = '';
    for (int i = 0; i < text.length; i++) {
      if (i == 2) {
        formattedText += ':';
      }
      formattedText += text[i];
    }

    // Additional check: seconds should not be > 59
    if (formattedText.length >= 5) {
      int? seconds = int.tryParse(formattedText.substring(3, 5));
      if (seconds != null && seconds > 59) {
        // Option: reject change if > 59
        return oldValue; 
      }
    }

    return TextEditingValue(
      text: formattedText,
      selection: TextSelection.collapsed(offset: formattedText.length),
    );
  }
}
