import 'package:flutter/services.dart';

class NumbersOnlyInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    final regExp = RegExp(r'^[0-9]+$');
    String value = '';
    if (newValue.text.isNotEmpty) {
      value = regExp.hasMatch(newValue.text) ? newValue.text : oldValue.text;
    }
    return TextEditingValue(text: value);
  }
}
