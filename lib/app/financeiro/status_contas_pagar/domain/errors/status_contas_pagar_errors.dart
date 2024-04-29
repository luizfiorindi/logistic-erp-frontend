final class StatusContasPagarSalvarError implements Exception {
  final String _message;

  StatusContasPagarSalvarError(this._message);

  @override
  String toString() {
    return _message;
  }
}

final class StatusContasPagarAlterarError implements Exception {
  final String _message;

  StatusContasPagarAlterarError(this._message);

  @override
  String toString() {
    return _message;
  }
}

final class StatusContasPagarExcluirError implements Exception {
  final String _message;

  StatusContasPagarExcluirError(this._message);

  @override
  String toString() {
    return _message;
  }
}

final class StatusContasPagarConsultarError implements Exception {
  final String _message;

  StatusContasPagarConsultarError(this._message);

  @override
  String toString() {
    return _message;
  }
}

final class StatusContasPagarConsultarVariosError implements Exception {
  final String _message;

  StatusContasPagarConsultarVariosError(this._message);

  @override
  String toString() {
    return _message;
  }
}
