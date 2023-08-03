class UsuarioSalvarError implements Exception {
  UsuarioSalvarError(this.message);
  final String message;
}

class UsuarioExcluirError implements Exception {
  UsuarioExcluirError(this.message);
  final String message;
}

class UsuarioConsultarError implements Exception {
  UsuarioConsultarError(this.message);
  final String message;
}

class UsuarioAlterarSenhaError implements Exception {
  UsuarioAlterarSenhaError(this.message);
  final String message;
}

class UsuarioAlterarError implements Exception {
  UsuarioAlterarError(this.message);
  final String message;
}
