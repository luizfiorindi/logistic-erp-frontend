import 'package:autlog_erp_front/app/value_objects/value_object.dart';

class NovaSenha implements ValueObject {
  NovaSenha(this._value);

  final String _value;

  @override
  String? validator() {
    if (_value.isEmpty) {
      return 'Nova Senha obrigatória';
    }

    final senhaValida = RegExp(
            r'^(?=.*[a-z])(?=.*[A-Z])(?=.*[0-9])(?=.*[@!?$+._\-])[a-zA-Z0-9@!?$+._\-]{8,}$')
        .hasMatch(_value);

    if (!senhaValida) {
      return 'Senha tem que ter no mínimo 8 caracteres\ncom 1 letra maiúscula, 1 letra minúscula,\n1 número e 1 caractere especial.\nCaracteres especiais permitidos: @ _ . ! - ? # \$ +';
    } else {
      return null;
    }
  }

  @override
  String toString() => _value;
}
