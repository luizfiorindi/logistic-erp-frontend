import 'package:asp/asp.dart';
import 'package:autlog_erp_front/app/auth/data/auth_repository.dart';
import 'package:autlog_erp_front/app/auth/domain/atoms/login_atoms.dart';
import 'package:autlog_erp_front/app/auth/domain/errors/auth_errors.dart';
import 'package:autlog_erp_front/app/auth/domain/states/login_state.dart';

class LoginReducer extends Reducer {
  final AuthRepository repository;

  LoginReducer(this.repository) {
    on(() => [setLogin], _setLogin);
  }

  _setLogin() async {
    loginState.value = LoginLoading();
    final login = setLogin.value;

    if (login == null) {
      loginState.value = LoginFailure('Dados inválidos');
      return;
    }

    try {
      final userResponse = await repository.getLogin(login);
      final userAccess = await repository.getAcessos(
        userResponse.usuario,
        userResponse.accessToken,
      );
      userResponse.acessos = userAccess;
      loginState.value = LoginSuccess(userResponse);
    } on LoginError catch (e) {
      loginState.value = LoginFailure(e.toString());
    }
  }
}
