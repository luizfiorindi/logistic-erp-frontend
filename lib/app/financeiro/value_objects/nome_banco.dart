import 'package:autlog_erp_front/app/value_objects/value_object.dart';

class NomeBanco implements ValueObject {
  final String _value;

  NomeBanco(this._value);

  @override
  String? validator() {
    if (_value.isEmpty) {
      return 'Nome é obrigatório';
    }
    if (_value.length > 100) {
      return 'Nome só pode ter até 100 caracteres';
    }
    return null;
  }

  @override
  String toString() => _value;
}
