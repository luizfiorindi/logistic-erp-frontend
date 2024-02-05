import 'package:intl/intl.dart';

class MonetaryConvertFormatter {
  static String getConvertedValue(double value) {
    final formatter = NumberFormat.currency(
      locale: 'pt_BR',
      symbol: 'R\$',
      decimalDigits: 2,
    );
    return formatter.format(value);
  }
}
