import 'package:autlog_erp_front/app/auth/domain/value_objects/id_usuario.dart';
import 'package:autlog_erp_front/app/auth/domain/value_objects/senha.dart';

class Login {
  Login({
    required String idUsuario,
    required String senha,
    required this.id,
    required this.accessToken,
    required this.refreshToken,
  })  : _idUsuario = IdUsuario(idUsuario),
        _senha = Senha(senha);

  factory Login.empty() {
    return Login(
      idUsuario: '',
      senha: '',
      id: -1,
      accessToken: '',
      refreshToken: '',
    );
  }

  int id;
  IdUsuario _idUsuario;
  Senha _senha;
  String accessToken;
  String refreshToken;

  IdUsuario get idUsuario => _idUsuario;
  void setIdUsuario(String? value) => _idUsuario = IdUsuario(value ?? '');

  Senha get senha => _senha;
  void setSenha(String? value) => _senha = Senha(value ?? '');

  Map<String, dynamic> toJson() {
    return {
      'id_usuario': idUsuario.toString(),
      'senha': senha.toString(),
    };
  }

  static Login fromJson(dynamic data) {
    return Login(
      idUsuario: '',
      senha: '',
      id: -1,
      accessToken: data['access_token'],
      refreshToken: data['refresh_token'],
    );
  }
}
