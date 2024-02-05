sealed class CaixinhaStates {}

final class CaixinhaInitialState extends CaixinhaStates {}

final class CaixinhaLoadingState extends CaixinhaStates {}

final class CaixinhaErrorState extends CaixinhaStates {
  final String _message;

  CaixinhaErrorState(this._message);

  String get message => _message;
}

final class CaixinhaSuccessState extends CaixinhaStates {
  final String _message;

  CaixinhaSuccessState(this._message);

  String get message => _message;
}

final class CaixinhaExcluirSuccessState extends CaixinhaStates {
  final String _message;

  CaixinhaExcluirSuccessState(this._message);

  String get message => _message;
}
