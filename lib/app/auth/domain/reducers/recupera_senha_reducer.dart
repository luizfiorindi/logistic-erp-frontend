import 'package:asp/asp.dart';
import 'package:autlog_erp_front/app/auth/data/auth_repository.dart';
import 'package:autlog_erp_front/app/auth/domain/atoms/recupera_senha_atoms.dart';
import 'package:autlog_erp_front/app/auth/domain/entities/recupera_senha.dart';
import 'package:autlog_erp_front/app/auth/domain/states/recupera_senha_state.dart';
import 'package:autlog_erp_front/app/auth/domain/errors/auth_errors.dart';

class RecuperaSenhaReducer extends Reducer {
  final AuthRepository repository;

  RecuperaSenhaReducer(this.repository) {
    on(() => [rsSolicitaToken], _rsSolicitaToken);
    on(() => [rsAlteraSenhaToken], _rsAlteraSenhaToken);
  }

  _rsSolicitaToken() async {
    recuperaSenhaState.value = RsLoading();
    final rSenha = rsSolicitaToken.value;
    try {
      final message = await repository.solicitaTokenSenha(rSenha);
      recuperaSenhaState.value = RsSolicitaTokenSuccess(message);
    } on SolicitaTokenSenhaError catch (e) {
      recuperaSenhaState.value = RsSolicitaTokenFailure(e.toString());
    }
  }

  _rsAlteraSenhaToken() async {
    recuperaSenhaState.value = RsLoading();
    final rSenha = rsAlteraSenhaToken.value;
    try {
      await repository.alteraSenhaToken(rSenha);
      recuperaSenhaState.value = RsAlteraSenhaTokenSuccess();
    } on AlteraSenhaTokenError catch (e) {
      recuperaSenhaState.value = RsAlteraSenhaTokenFailure(e.toString());
    }
  }

  @override
  void dispose() {
    super.dispose();
    rsAlteraSenhaToken.value = RecuperaSenha.empty();
    rsSolicitaToken.value = RecuperaSenha.empty();
    recuperaSenhaState.value = RsInitial();
  }
}
