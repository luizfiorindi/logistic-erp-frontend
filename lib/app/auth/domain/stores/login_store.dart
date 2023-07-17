import 'package:autlog_erp_front/app/auth/data/auth_repository.dart';
import 'package:autlog_erp_front/app/auth/domain/auth_user.dart';
import 'package:autlog_erp_front/app/auth/domain/errors/auth_errors.dart';
import 'package:autlog_erp_front/app/auth/domain/states/login_state.dart';
import 'package:autlog_erp_front/app/auth/domain/stores/auth_store.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_modular/flutter_modular.dart';

class LoginStore extends Cubit<LoginState> {
  LoginStore() : super(LoginInitial());

  AuthRepository repository = Modular.get<AuthRepository>();
  AuthStore authStore = Modular.get<AuthStore>();

  Future<void> setLogin(String user, String pass) async {
    emit(LoginLoading());
    try {
      AuthUser userResponse = await repository.getLogin(user, pass);
      authStore.setLogin(userResponse);
      emit(LoginSuccess());
    } on LoginError catch (e) {
      emit(LoginFailure(e.toString()));
    }
  }

  String? validaUsuario(String? value) {
    if (value == null || value.isEmpty) {
      return 'Usuário obrigatório';
    } else {
      return null;
    }
  }

  String? validaSenha(String? value) {
    if (value == null || value.isEmpty) {
      return 'Senha obrigatória';
    } else {
      return null;
    }
  }
}
