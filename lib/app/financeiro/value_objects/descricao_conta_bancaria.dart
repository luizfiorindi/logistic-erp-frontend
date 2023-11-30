import 'package:autlog_erp_front/app/value_objects/value_object.dart';

class DescricaoContaBancaria implements ValueObject {
  final String _value;

  DescricaoContaBancaria(this._value);

  @override
  String? validator() {
    if (_value.isEmpty) {
      return 'Descrição é obrigatória';
    }
    if (_value.length > 100) {
      return 'Descrição só pode ter até 100 caracteres';
    }
    return null;
  }

  @override
  String toString() {
    return _value;
  }
}
