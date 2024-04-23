import 'package:autlog_erp_front/app/value_objects/value_object.dart';
import 'package:cpf_cnpj_validator/cnpj_validator.dart';

class CNPJ implements ValueObject {
  final String _value;

  CNPJ(this._value);

  String get formattedValue => CNPJValidator.format(_value);

  @override
  String? validator() {
    if (!CNPJValidator.isValid(_value)) return 'CNPJ inválido';
    return null;
  }

  @override
  String toString() {
    final cnpj =
        _value.replaceAll('.', '').replaceAll('/', '').replaceAll('-', '');
    return cnpj;
  }
}
