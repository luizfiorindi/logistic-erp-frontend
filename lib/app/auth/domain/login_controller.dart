import 'package:autlog_erp_front/app/auth/domain/login_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginController extends Cubit<LoginState> {
  LoginController() : super(LoginInitial());

  void setLogin(String user, String pass) async {
    emit(LoginLoading());
    await Future.delayed(const Duration(seconds: 2));
    if (user == 'luiz') {
      emit(LoginSuccess());
    } else {
      emit(LoginFailure());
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
