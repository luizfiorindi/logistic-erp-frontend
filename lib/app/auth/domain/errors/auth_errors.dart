class LoginError implements Exception {
  LoginError(this._message);

  final String _message;

  @override
  String toString() {
    return _message;
  }
}

class AlteraSenhaError implements Exception {
  AlteraSenhaError(this._message);

  final String _message;

  @override
  String toString() {
    return _message;
  }
}

class AtualizaTokenError implements Exception {
  AtualizaTokenError(this._message);

  final String _message;

  @override
  String toString() {
    return _message;
  }
}
