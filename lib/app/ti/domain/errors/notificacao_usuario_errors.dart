class ConsultarNotificacaoError implements Exception {
  final String _message;

  ConsultarNotificacaoError(this._message);

  @override
  String toString() {
    return _message;
  }
}

class ConsultarNotificacaoUsuarioError implements Exception {
  final String _message;

  ConsultarNotificacaoUsuarioError(this._message);

  @override
  String toString() {
    return _message;
  }
}

class AdicionarNotificacaoError implements Exception {
  final String _message;

  AdicionarNotificacaoError(this._message);

  @override
  String toString() {
    return _message;
  }
}

class RemoverNotificacaoError implements Exception {
  final String _message;

  RemoverNotificacaoError(this._message);

  @override
  String toString() {
    return _message;
  }
}
