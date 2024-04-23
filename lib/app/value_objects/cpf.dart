import 'package:autlog_erp_front/app/value_objects/value_object.dart';
import 'package:cpf_cnpj_validator/cpf_validator.dart';

class CPF implements ValueObject {
  final String _value;

  CPF(this._value);

  @override
  String? validator() {
    if (!CPFValidator.isValid(_value)) return "CPF inválido";
    return null;
  }

  String get formattedValue => CPFValidator.format(_value);

  @override
  String toString() {
    final cpf = _value.replaceAll('.', '').replaceAll('-', '');
    return cpf;
  }
}
