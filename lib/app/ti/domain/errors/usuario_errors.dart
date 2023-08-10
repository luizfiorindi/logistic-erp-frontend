class UsuarioSalvarError implements Exception {
  UsuarioSalvarError(this._message);

  final String _message;

  @override
  String toString() {
    return _message;
  }
}

class UsuarioExcluirError implements Exception {
  UsuarioExcluirError(this._message);
  final String _message;

  @override
  String toString() {
    return _message;
  }
}

class UsuarioConsultarError implements Exception {
  UsuarioConsultarError(this._message);
  final String _message;

  @override
  String toString() {
    return _message;
  }
}

class UsuarioAlterarSenhaError implements Exception {
  UsuarioAlterarSenhaError(this._message);
  final String _message;

  @override
  String toString() {
    return _message;
  }
}

class UsuarioAlterarError implements Exception {
  UsuarioAlterarError(this._message);
  final String _message;

  @override
  String toString() {
    return _message;
  }
}
