import 'package:autlog_erp_front/app/auth/data/auth_repository.dart';
import 'package:autlog_erp_front/app/auth/domain/errors/auth_errors.dart';
import 'package:autlog_erp_front/app/auth/domain/states/login_state.dart';
import 'package:autlog_erp_front/app/auth/domain/stores/auth_store.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../entities/login.dart';

class LoginStore extends Cubit<LoginState> {
  LoginStore(this.repository, this.authStore) : super(LoginInitial());

  final AuthRepository repository;
  final AuthStore authStore;

  Future<void> setLogin(Login login) async {
    emit(LoginLoading());
    try {
      final userResponse = await repository.getLogin(login);
      final userAccess = await repository.getAcessos(
          userResponse.usuario, userResponse.accessToken);
      userResponse.acessos = userAccess;
      authStore.setLogin(userResponse);
      emit(LoginSuccess());
    } on LoginError catch (e) {
      emit(LoginFailure(e.toString()));
    }
  }
}
