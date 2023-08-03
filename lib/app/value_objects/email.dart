import 'package:autlog_erp_front/app/value_objects/value_object.dart';

class Email implements ValueObject {
  Email(this._value);

  final String _value;

  @override
  String? validator() {
    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(_value)) {
      return 'Email inválido';
    }
    if (_value.length > 50) {
      return 'Email deve ter no máximo 50 caracteres';
    }
    return null;
  }

  @override
  String toString() => _value;
}
