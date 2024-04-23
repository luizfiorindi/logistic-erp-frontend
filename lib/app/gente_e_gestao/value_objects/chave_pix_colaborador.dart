import 'package:autlog_erp_front/app/value_objects/value_object.dart';

class ChavePixColaborador implements ValueObject {
  final String _value;

  ChavePixColaborador(this._value);

  @override
  String? validator() {
    if (_value.length > 100) return 'Chave Pix só pode ter até 100 caracteres';
    return null;
  }

  @override
  String toString() {
    return _value;
  }
}
