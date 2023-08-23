import 'package:asp/asp.dart';
import 'package:autlog_erp_front/app/auth/data/auth_repository.dart';
import 'package:autlog_erp_front/app/auth/domain/atoms/altera_senha_atoms.dart';
import 'package:autlog_erp_front/app/auth/domain/errors/auth_errors.dart';
import 'package:autlog_erp_front/app/auth/domain/states/alterar_senha_state.dart';

class AlteraSenhaReducer extends Reducer {
  final AuthRepository repository;

  AlteraSenhaReducer(this.repository) {
    on(() => [alteraSenhaSubmit], _alterarSenhaSubmit);
  }

  _alterarSenhaSubmit() async {
    alteraSenhaState.value = AlterarSenhaLoading();
    final alteraSenha = alteraSenhaSubmit.value;
    try {
      await repository.alterarSenha(alteraSenha);
      alteraSenhaState.value = AlterarSenhaSuccess();
    } on AlteraSenhaError catch (e) {
      alteraSenhaState.value = AlterarSenhaFailure(e.toString());
    }
  }
}
