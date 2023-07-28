sealed class AlterarSenhaState {}

final class AlterarSenhaInitial extends AlterarSenhaState {}

final class AlterarSenhaLoading extends AlterarSenhaState {}

final class AlterarSenhaSuccess extends AlterarSenhaState {
  String message = 'Senha alterada com sucesso';
}

final class AlterarSenhaFailure extends AlterarSenhaState {
  AlterarSenhaFailure(this.message);
  final String message;
}
