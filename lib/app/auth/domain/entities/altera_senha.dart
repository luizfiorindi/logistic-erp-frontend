import 'package:autlog_erp_front/app/auth/domain/value_objects/id_usuario.dart';
import 'package:autlog_erp_front/app/auth/domain/value_objects/nova_senha.dart';
import 'package:autlog_erp_front/app/auth/domain/value_objects/senha.dart';

class AlteraSenha {
  AlteraSenha({
    required this.id,
    required String idUsuario,
    required String senha,
    required String novaSenha,
    required String rdNovaSenha,
  })  : _idUsuario = IdUsuario(idUsuario),
        _senha = Senha(senha),
        _novaSenha = NovaSenha(novaSenha),
        _rdNovaSenha = NovaSenha(rdNovaSenha);

  factory AlteraSenha.empty() {
    return AlteraSenha(
      id: -1,
      idUsuario: '',
      senha: '',
      novaSenha: '',
      rdNovaSenha: '',
    );
  }

  int id;
  IdUsuario _idUsuario;
  Senha _senha;
  NovaSenha _novaSenha;
  NovaSenha _rdNovaSenha;

  IdUsuario get idUsuario => _idUsuario;
  void setIdUsuario(String? value) => _idUsuario = IdUsuario(value ?? '');

  Senha get senha => _senha;
  void setSenha(String? value) => _senha = Senha(value ?? '');

  NovaSenha get novaSenha => _novaSenha;
  void setNovaSenha(String? value) => _novaSenha = NovaSenha(value ?? '');

  NovaSenha get rdNovaSenha => _rdNovaSenha;
  void setrdNovaSenha(String? value) => _rdNovaSenha = NovaSenha(value ?? '');

  String? validaRedigiteNovaSenha() {
    if (_novaSenha.toString() != _rdNovaSenha.toString()) {
      return 'Redigite Nova Senha deve ser igual à Nova Senha';
    } else {
      return null;
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'id_usuario': idUsuario.toString(),
      'senha': senha.toString(),
      'nova_senha': novaSenha.toString(),
    };
  }
}
