class GeneroSalvarError implements Exception {
  final String _message;

  GeneroSalvarError(this._message);

  @override
  String toString() {
    return _message;
  }
}

class GeneroAlterarError implements Exception {
  final String _message;

  GeneroAlterarError(this._message);

  @override
  String toString() {
    return _message;
  }
}

class GeneroExcluirError implements Exception {
  final String _message;

  GeneroExcluirError(this._message);

  @override
  String toString() {
    return _message;
  }
}

class GeneroConsultarError implements Exception {
  final String _message;

  GeneroConsultarError(this._message);

  @override
  String toString() {
    return _message;
  }
}

class GeneroConsultarVariosError implements Exception {
  final String _message;

  GeneroConsultarVariosError(this._message);

  @override
  String toString() {
    return _message;
  }
}
