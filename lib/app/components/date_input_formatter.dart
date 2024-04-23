import 'package:flutter/services.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class DateInputFormatter {
  TextInputFormatter getFormatter() {
    return MaskTextInputFormatter(
      mask: '##/##/####',
    );
  }

  String getValueFormatter(String? value) {
    if (value == null) return '';
    value = value.replaceAll('/', '');
    if (value.length < 8) return value;
    final dateValue =
        '${value.substring(4, 8)}-${value.substring(2, 4)}-${value.substring(0, 2)}';
    return dateValue;
  }

  String? getBRValue(DateTime? value) {
    if (value == null) return null;
    final day = value.day.toString();
    final month = value.month.toString();
    final year = value.year.toString();
    final date =
        '${day.padLeft(2, '0')}/${month.padLeft(2, '0')}/${year.padLeft(2, '0')}';
    return date;
  }
}
