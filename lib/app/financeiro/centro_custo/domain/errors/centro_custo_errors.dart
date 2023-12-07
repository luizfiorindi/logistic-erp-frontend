class CentroCustoSalvarError implements Exception {
  final String _message;

  CentroCustoSalvarError(this._message);

  @override
  String toString() {
    return _message;
  }
}

class CentroCustoAlterarError implements Exception {
  final String _message;

  CentroCustoAlterarError(this._message);

  @override
  String toString() {
    return _message;
  }
}

class CentroCustoConsultarError implements Exception {
  final String _message;

  CentroCustoConsultarError(this._message);

  @override
  String toString() {
    return _message;
  }
}

class CentroCustoConsultarVariosError implements Exception {
  final String _message;

  CentroCustoConsultarVariosError(this._message);

  @override
  String toString() {
    return _message;
  }
}
