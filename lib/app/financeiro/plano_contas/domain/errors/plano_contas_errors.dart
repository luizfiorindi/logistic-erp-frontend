class PlanoContasSalvarError implements Exception {
  final String _message;

  PlanoContasSalvarError(this._message);

  @override
  String toString() {
    return _message;
  }
}

class PlanoContasAlterarError implements Exception {
  final String _message;

  PlanoContasAlterarError(this._message);

  @override
  String toString() {
    return _message;
  }
}

class PlanoContasConsultarError implements Exception {
  final String _message;

  PlanoContasConsultarError(this._message);

  @override
  String toString() {
    return _message;
  }
}

class PlanoContasConsultarVariosError implements Exception {
  final String _message;

  PlanoContasConsultarVariosError(this._message);

  @override
  String toString() {
    return _message;
  }
}
