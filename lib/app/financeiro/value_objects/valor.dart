import 'package:autlog_erp_front/app/components/monetary_convert_formatter.dart';
import 'package:autlog_erp_front/app/value_objects/value_object.dart';

class Valor implements ValueObject {
  final double _value;

  Valor(this._value);

  double get value => _value;

  @override
  String? validator() {
    if (_value <= 0) return 'Valor deve ser maior que 0';
    return null;
  }

  @override
  String toString() {
    final newValue = MonetaryConvertFormatter.getConvertedValue(_value);
    return newValue;
  }
}
