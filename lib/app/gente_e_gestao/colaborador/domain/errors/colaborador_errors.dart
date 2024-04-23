class ColaboradorSalvarError implements Exception {
  final String _message;

  ColaboradorSalvarError(this._message);

  @override
  String toString() {
    return _message;
  }
}

class ColaboradorAlterarError implements Exception {
  final String _message;

  ColaboradorAlterarError(this._message);

  @override
  String toString() {
    return _message;
  }
}

class ColaboradorConsultarError implements Exception {
  final String _message;

  ColaboradorConsultarError(this._message);

  @override
  String toString() {
    return _message;
  }
}

class ColaboradorConsultarVariosError implements Exception {
  final String _message;

  ColaboradorConsultarVariosError(this._message);

  @override
  String toString() {
    return _message;
  }
}
