import 'package:autlog_erp_front/app/auth/data/models/auth_user.dart';
import 'package:autlog_erp_front/app/auth/domain/states/auth_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthStore extends Cubit<AuthState> {
  AuthStore() : super(LoggedOut());

  AuthUser? _user;

  AuthUser? get user => _user;

  void setLogin(AuthUser user) {
    _user = user;
    emit(LoggedIn());
  }

  void setLogout() {
    _user = null;
    emit(LoggedOut());
  }
}
