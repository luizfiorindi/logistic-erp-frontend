class AuthUser {
  AuthUser({
    required this.usuario,
    required this.accessToken,
    required this.refreshToken,
    required this.acessos,
  });

  String usuario;
  String accessToken;
  String refreshToken;
  Map<String, bool> acessos;
}
