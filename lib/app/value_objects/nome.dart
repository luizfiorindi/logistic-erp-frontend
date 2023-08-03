import 'package:autlog_erp_front/app/value_objects/value_object.dart';

class Nome implements ValueObject {
  Nome(this._value);

  final String _value;

  @override
  String? validator() {
    if (_value.isEmpty) {
      return 'Nome é obrigatório';
    }
    if (_value.length > 50) {
      return 'Nome deve ter no máximo 50 caracteres';
    }
    return null;
  }

  @override
  String toString() => _value;
}
