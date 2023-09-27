class PerfilAcessosSalvarError implements Exception {
  PerfilAcessosSalvarError(this._message);

  final String _message;

  @override
  String toString() {
    return _message;
  }
}

class PerfilAcessosAlterarError implements Exception {
  PerfilAcessosAlterarError(this._message);

  final String _message;

  @override
  String toString() {
    return _message;
  }
}

class PerfilAcessosConsultarError implements Exception {
  PerfilAcessosConsultarError(this._message);

  final String _message;

  @override
  String toString() {
    return _message;
  }
}

class PerfilAcessosConsultarVariosError implements Exception {
  PerfilAcessosConsultarVariosError(this._message);

  final String _message;

  @override
  String toString() {
    return _message;
  }
}
