class PerfilUsuarioAdicionarError implements Exception {
  final String _message;

  PerfilUsuarioAdicionarError(this._message);

  @override
  String toString() {
    return _message;
  }
}

class PerfilUsuarioRemoverError implements Exception {
  final String _message;

  PerfilUsuarioRemoverError(this._message);

  @override
  String toString() {
    return _message;
  }
}

class PerfilUsuarioConsultarError implements Exception {
  final String _message;

  PerfilUsuarioConsultarError(this._message);

  @override
  String toString() {
    return _message;
  }
}
