import 'package:flutter/services.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class CPNJInputFormatter {
  static TextInputFormatter getFormatter() {
    return MaskTextInputFormatter(
      mask: '##.###.###/####-##',
    );
  }

  static String? getUnformatter(String? value) {
    if (value == null) return null;
    final newValue =
        value.replaceAll('.', '').replaceAll('-', '').replaceAll('/', '');
    return newValue;
  }
}
