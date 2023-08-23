import 'package:asp/asp.dart';
import 'package:autlog_erp_front/app/auth/domain/atoms/auth_atoms.dart';
import 'package:autlog_erp_front/app/auth/domain/states/auth_state.dart';

class AuthReducer extends Reducer {
  AuthReducer() {
    on(() => [setUser], _setLogin);
    on(() => [setLogout], _setLogout);
  }

  _setLogin() {
    final authUser = setUser.value;
    if (authUser != null) {
      user.value = authUser;
      userState.value = LoggedIn();
    } else {
      _setLogout();
    }
  }

  _setLogout() {
    user.value = null;
    userState.value = LoggedOut();
  }
}
