import 'package:autlog_erp_front/app/value_objects/value_object.dart';

class IDBanco implements ValueObject {
  final String _value;

  IDBanco(this._value);

  int get value => int.tryParse(_value) ?? -1;

  @override
  String? validator() {
    if (_value.isEmpty) {
      return 'Código é obrigatório';
    }
    if (value == -1) {
      return 'Código inválido';
    }
    return null;
  }

  @override
  String toString() => _value;
}
