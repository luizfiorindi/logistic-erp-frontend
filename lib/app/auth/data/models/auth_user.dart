import 'package:autlog_erp_front/app/auth/data/models/user_access.dart';

class AuthUser {
  AuthUser({
    required this.usuario,
    required this.accessToken,
    required this.refreshToken,
    this.acessos,
  });

  String usuario;
  String accessToken;
  String refreshToken;
  UserAccess? acessos;

  @override
  String toString() {
    return 'usuario: $usuario | accessToken: $accessToken | refreshToken: $refreshToken | acessos: $acessos';
  }
}
