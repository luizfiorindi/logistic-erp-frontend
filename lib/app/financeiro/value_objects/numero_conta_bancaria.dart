import 'package:autlog_erp_front/app/value_objects/value_object.dart';

class NumeroContaBancaria implements ValueObject {
  final String _value;

  NumeroContaBancaria(this._value);

  @override
  String? validator() {
    if (_value.isEmpty) {
      return 'Conta é obrigatória';
    }
    if (_value.length > 20) {
      return 'Conta só pode ter até 20 caracteres';
    }
    return null;
  }

  @override
  String toString() {
    return _value;
  }
}
