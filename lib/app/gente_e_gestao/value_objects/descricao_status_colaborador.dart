import 'package:autlog_erp_front/app/value_objects/value_object.dart';

class DescricaoStatusColaborador implements ValueObject {
  final String _value;

  DescricaoStatusColaborador(this._value);

  @override
  String? validator() {
    if (_value.isEmpty) return 'Descrição é obrigatória';
    if (_value.length > 30) return 'Descrição só pode ter até 30 caracteres';
    return null;
  }

  @override
  String toString() {
    return _value.toUpperCase();
  }
}
