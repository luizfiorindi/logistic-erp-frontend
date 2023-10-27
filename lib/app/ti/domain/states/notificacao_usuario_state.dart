sealed class NotificacaoUsuarioStates {}

final class NotificacaoUsuarioInitialState extends NotificacaoUsuarioStates {}

final class NotificacaoUsuarioLoadingState extends NotificacaoUsuarioStates {}

final class NotificacaoUsuarioSuccessState extends NotificacaoUsuarioStates {
  final String _message;

  NotificacaoUsuarioSuccessState(this._message);

  String get message => _message;
}

final class NotificacaoUsuarioErrorState extends NotificacaoUsuarioStates {
  final String _message;

  NotificacaoUsuarioErrorState(this._message);

  String get message => _message;
}
