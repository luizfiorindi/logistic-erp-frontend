import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

class MonetaryInputFormatter extends TextInputFormatter {
  MonetaryInputFormatter({required this.maxDigits});
  final int maxDigits;

  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    if (newValue.selection.baseOffset == 0) return newValue;

    if (newValue.selection.baseOffset > maxDigits) return oldValue;

    double? value = double.tryParse(newValue.text);

    if (value == null) return newValue;

    final formatter = NumberFormat('#,##0.00', 'pt_BR');
    String newText = formatter.format(value / 100);
    return newValue.copyWith(
      text: newText,
      selection: TextSelection.collapsed(offset: newText.length),
    );
  }
}
