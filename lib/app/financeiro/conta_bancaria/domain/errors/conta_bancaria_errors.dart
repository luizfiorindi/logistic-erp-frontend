class ContaBancariaSalvarError implements Exception {
  final String _message;

  ContaBancariaSalvarError(this._message);

  @override
  String toString() {
    return _message;
  }
}

class ContaBancariaAlterarError implements Exception {
  final String _message;

  ContaBancariaAlterarError(this._message);

  @override
  String toString() {
    return _message;
  }
}

class ContaBancariaConsultarError implements Exception {
  final String _message;

  ContaBancariaConsultarError(this._message);

  @override
  String toString() {
    return _message;
  }
}

class ContaBancariaConsultarVariosError implements Exception {
  final String _message;

  ContaBancariaConsultarVariosError(this._message);

  @override
  String toString() {
    return _message;
  }
}
