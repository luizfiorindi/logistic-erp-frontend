import 'package:autlog_erp_front/app/auth/domain/value_objects/value_object.dart';

class NovaSenha implements ValueObject {
  NovaSenha(this._value);

  final String _value;

  @override
  String? validator() {
    if (_value.isEmpty) {
      return 'Nova Senha obrigatória';
    }

    final senhaValida = RegExp(r'^[\w@!?$+.\-]{8,}$').hasMatch(_value);

    if (!senhaValida) {
      return 'Nova senha inválida';
    } else {
      return null;
    }
  }

  @override
  String toString() => _value;
}
