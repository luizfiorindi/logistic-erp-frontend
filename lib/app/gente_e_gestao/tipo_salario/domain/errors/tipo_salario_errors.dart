class TipoSalarioSalvarError implements Exception {
  final String _message;

  TipoSalarioSalvarError(this._message);

  @override
  String toString() {
    return _message;
  }
}

class TipoSalarioAlterarError implements Exception {
  final String _message;

  TipoSalarioAlterarError(this._message);

  @override
  String toString() {
    return _message;
  }
}

class TipoSalarioExcluirError implements Exception {
  final String _message;

  TipoSalarioExcluirError(this._message);

  @override
  String toString() {
    return _message;
  }
}

class TipoSalarioConsultarError implements Exception {
  final String _message;

  TipoSalarioConsultarError(this._message);

  @override
  String toString() {
    return _message;
  }
}

class TipoSalarioConsultarVariosError implements Exception {
  final String _message;

  TipoSalarioConsultarVariosError(this._message);

  @override
  String toString() {
    return _message;
  }
}
