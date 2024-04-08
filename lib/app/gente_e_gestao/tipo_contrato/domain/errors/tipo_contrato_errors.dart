class TipoContratoSalvarError implements Exception {
  final String _message;

  TipoContratoSalvarError(this._message);

  @override
  String toString() {
    return _message;
  }
}

class TipoContratoaAlterarError implements Exception {
  final String _message;

  TipoContratoaAlterarError(this._message);

  @override
  String toString() {
    return _message;
  }
}

class TipoContratoaExcluirError implements Exception {
  final String _message;

  TipoContratoaExcluirError(this._message);

  @override
  String toString() {
    return _message;
  }
}

class TipoContratoConsultarError implements Exception {
  final String _message;

  TipoContratoConsultarError(this._message);

  @override
  String toString() {
    return _message;
  }
}

class TipoContratoConsultarVariosError implements Exception {
  final String _message;

  TipoContratoConsultarVariosError(this._message);

  @override
  String toString() {
    return _message;
  }
}
