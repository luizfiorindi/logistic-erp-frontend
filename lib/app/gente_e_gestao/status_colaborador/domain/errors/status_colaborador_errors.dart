class StatusColaboradorSalvarError implements Exception {
  final String _message;

  StatusColaboradorSalvarError(this._message);

  @override
  String toString() {
    return _message;
  }
}

class StatusColaboradorAlterarError implements Exception {
  final String _message;

  StatusColaboradorAlterarError(this._message);

  @override
  String toString() {
    return _message;
  }
}

class StatusColaboradorExcluirError implements Exception {
  final String _message;

  StatusColaboradorExcluirError(this._message);

  @override
  String toString() {
    return _message;
  }
}

class StatusColaboradorConsultarError implements Exception {
  final String _message;

  StatusColaboradorConsultarError(this._message);

  @override
  String toString() {
    return _message;
  }
}

class StatusColaboradorConsultarVariosError implements Exception {
  final String _message;

  StatusColaboradorConsultarVariosError(this._message);

  @override
  String toString() {
    return _message;
  }
}
