sealed class RecuperaSenhaState {}

final class RsInitial extends RecuperaSenhaState {}

final class RsLoading extends RecuperaSenhaState {}

final class RsSolicitaTokenSuccess extends RecuperaSenhaState {
  final String message;

  RsSolicitaTokenSuccess(this.message);
}

final class RsSolicitaTokenFailure extends RecuperaSenhaState {
  final String message;

  RsSolicitaTokenFailure(this.message);
}

final class RsAlteraSenhaTokenSuccess extends RecuperaSenhaState {
  String message;

  RsAlteraSenhaTokenSuccess({String ms = 'Senha alterada com sucesso'})
      : message = ms;
}

final class RsAlteraSenhaTokenFailure extends RecuperaSenhaState {
  final String message;

  RsAlteraSenhaTokenFailure(this.message);
}
