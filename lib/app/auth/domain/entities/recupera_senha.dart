import 'package:autlog_erp_front/app/value_objects/id_usuario.dart';
import 'package:autlog_erp_front/app/value_objects/nova_senha.dart';

class RecuperaSenha {
  int id;
  IdUsuario _idUsuario;
  String _token;
  NovaSenha _novaSenha;
  NovaSenha _rdNovaSenha;

  IdUsuario get idUsuario => _idUsuario;
  void setIdUsuario(String? value) => _idUsuario = IdUsuario(value ?? '');

  NovaSenha get novaSenha => _novaSenha;
  void setNovaSenha(String? value) => _novaSenha = NovaSenha(value ?? '');

  NovaSenha get rdNovaSenha => _rdNovaSenha;
  void setrdNovaSenha(String? value) => _rdNovaSenha = NovaSenha(value ?? '');

  String get token => _token;
  void setToken(String? value) => _token = value ?? '';

  RecuperaSenha({
    required this.id,
    required String idUsuario,
    required String token,
    required String novaSenha,
    required String rdNovaSenha,
  })  : _idUsuario = IdUsuario(idUsuario),
        _token = token,
        _novaSenha = NovaSenha(novaSenha),
        _rdNovaSenha = NovaSenha(rdNovaSenha);

  factory RecuperaSenha.empty() {
    return RecuperaSenha(
      id: -1,
      idUsuario: '',
      token: '',
      novaSenha: '',
      rdNovaSenha: '',
    );
  }

  String? validaRedigiteNovaSenha() {
    if (_novaSenha.toString() != _rdNovaSenha.toString()) {
      return 'Redigite Nova Senha e Nova Senha devem\nser iguais';
    } else {
      return null;
    }
  }

  String? validaToken() {
    if (_token.isEmpty) {
      return 'Token obrigatório';
    }
    return null;
  }
}
