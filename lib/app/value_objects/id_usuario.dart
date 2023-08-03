import 'package:autlog_erp_front/app/value_objects/value_object.dart';

class IdUsuario implements ValueObject {
  IdUsuario(this._value);

  final String _value;

  @override
  String? validator() {
    if (_value.isEmpty) {
      return 'Usuário obrigatório';
    }
    if (_value.length > 20) {
      return 'Usuário deve ter no máximo 20 caracteres';
    }
    return null;
  }

  @override
  String toString() => _value;
}
