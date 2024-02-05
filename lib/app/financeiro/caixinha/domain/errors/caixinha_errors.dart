class CaixinhaSalvarError implements Exception {
  final String _message;

  CaixinhaSalvarError(this._message);

  @override
  String toString() {
    return _message;
  }
}

class CaixinhaAlterarError implements Exception {
  final String _message;

  CaixinhaAlterarError(this._message);

  @override
  String toString() {
    return _message;
  }
}

class CaixinhaExcluirError implements Exception {
  final String _message;

  CaixinhaExcluirError(this._message);

  @override
  String toString() {
    return _message;
  }
}

class CaixinhaConsultarError implements Exception {
  final String _message;

  CaixinhaConsultarError(this._message);

  @override
  String toString() {
    return _message;
  }
}

class CaixinhaExportarXLSError implements Exception {
  final String _message;

  CaixinhaExportarXLSError(this._message);

  @override
  String toString() {
    return _message;
  }
}
