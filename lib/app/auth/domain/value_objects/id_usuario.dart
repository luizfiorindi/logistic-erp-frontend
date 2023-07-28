import 'package:autlog_erp_front/app/auth/domain/value_objects/value_object.dart';

class IdUsuario implements ValueObject {
  IdUsuario(this._value);

  final String _value;

  @override
  String? validator() {
    if (_value.isEmpty) {
      return 'Usuário obrigatório';
    } else {
      return null;
    }
  }

  @override
  String toString() => _value;
}
