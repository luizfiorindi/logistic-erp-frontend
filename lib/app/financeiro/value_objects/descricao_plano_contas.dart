import 'package:autlog_erp_front/app/value_objects/value_object.dart';

class DescricaoPlanoContas implements ValueObject {
  final String _value;

  DescricaoPlanoContas(this._value);

  @override
  String? validator() {
    if (_value.isEmpty) {
      return 'Descrição é obrigatória';
    }
    if (_value.length > 50) {
      return 'Descrição só pode ter até 50 caracteres';
    }
    return null;
  }

  @override
  String toString() {
    return _value;
  }
}
