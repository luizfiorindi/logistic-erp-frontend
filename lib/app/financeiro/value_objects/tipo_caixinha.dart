import 'package:autlog_erp_front/app/value_objects/value_object.dart';

enum TipoCaixinhaValores {
  credito(flag: 'C'),
  debito(flag: 'D'),
  geral(flag: 'G');

  final String flag;

  const TipoCaixinhaValores({required this.flag});
}

class TipoCaixinha implements ValueObject {
  final TipoCaixinhaValores _value;

  TipoCaixinha(this._value);

  String get value => _value.flag;

  TipoCaixinhaValores get typeValue => _value;

  @override
  String? validator() {
    if (_value == TipoCaixinhaValores.geral) return 'Tipo é obrigatório';
    return null;
  }

  @override
  String toString() {
    if (_value == TipoCaixinhaValores.credito) return 'Crédito';
    if (_value == TipoCaixinhaValores.debito) return 'Débito';
    return '';
  }
}
