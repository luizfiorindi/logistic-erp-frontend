class CategoriaCaixinhaSalvarError implements Exception {
  final String _message;

  CategoriaCaixinhaSalvarError(this._message);

  @override
  String toString() {
    return _message;
  }
}

class CategoriaCaixinhaAlterarError implements Exception {
  final String _message;

  CategoriaCaixinhaAlterarError(this._message);

  @override
  String toString() {
    return _message;
  }
}

class CategoriaCaixinhaConsultarError implements Exception {
  final String _message;

  CategoriaCaixinhaConsultarError(this._message);

  @override
  String toString() {
    return _message;
  }
}

class CategoriaCaixinhaConsultarVariosError implements Exception {
  final String _message;

  CategoriaCaixinhaConsultarVariosError(this._message);

  @override
  String toString() {
    return _message;
  }
}
