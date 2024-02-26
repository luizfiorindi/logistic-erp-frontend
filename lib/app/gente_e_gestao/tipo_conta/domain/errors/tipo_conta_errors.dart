class TipoContaSalvarError implements Exception {
  final String _message;

  TipoContaSalvarError(this._message);

  @override
  String toString() {
    return _message;
  }
}

class TipoContaAlterarError implements Exception {
  final String _message;

  TipoContaAlterarError(this._message);

  @override
  String toString() {
    return _message;
  }
}

class TipoContaExcluirError implements Exception {
  final String _message;

  TipoContaExcluirError(this._message);

  @override
  String toString() {
    return _message;
  }
}

class TipoContaConsultarError implements Exception {
  final String _message;

  TipoContaConsultarError(this._message);

  @override
  String toString() {
    return _message;
  }
}

class TipoContaConsultarVariosError implements Exception {
  final String _message;

  TipoContaConsultarVariosError(this._message);

  @override
  String toString() {
    return _message;
  }
}
