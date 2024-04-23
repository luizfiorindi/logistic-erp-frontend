import 'package:autlog_erp_front/app/value_objects/value_object.dart';

class DataColaborador implements ValueObject {
  final String _value;

  DataColaborador(this._value);

  DateTime? get value => DateTime.tryParse(_value);

  @override
  String? validator() {
    if (_value.isEmpty) return null;
    if (DateTime.tryParse(_value) == null) return 'Data inválida';
    return null;
  }

  @override
  String toString() {
    return _value;
  }
}
