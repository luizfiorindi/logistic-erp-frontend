import 'package:autlog_erp_front/app/value_objects/value_object.dart';

class IDCategoriaCaixinha implements ValueObject {
  final int _value;

  IDCategoriaCaixinha(this._value);

  int get value => _value;

  @override
  String? validator() {
    if (_value <= 0) return 'Categoria é obrigatória';
    return null;
  }
}
