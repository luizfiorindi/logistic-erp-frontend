import 'package:autlog_erp_front/app/auth/data/models/auth_user.dart';
import 'package:autlog_erp_front/app/auth/domain/atoms/auth_atoms.dart';
import 'package:autlog_erp_front/app/auth/domain/reducers/auth_reducer.dart';
import 'package:autlog_erp_front/app/auth/domain/states/auth_state.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  AuthReducer();
  test('Deve fazer o login e retornar estado de LoggedIn', () {
    final state = userState;
    expect(state.buffer(2), completion([isA<LoggedIn>()]));
    setLogin.setValue(
        AuthUser(usuario: 'teste', accessToken: '123', refreshToken: '321'));
  });

  test('Deve fazer o login e retornar um user', () {
    final state = user;
    expect(
        state.buffer(2),
        completion(
          [isA<AuthUser>()],
        ));
    setLogin.setValue(
        AuthUser(usuario: 'teste', accessToken: '123', refreshToken: '321'));
  });

  test('Não deve fazer o login com user nulo', () {
    final state = userState;
    expect(
      state.buffer(2),
      completion([isA<LoggedOut>()]),
    );
    setLogin.setValue(null);
  });

  test('Deve fazer um logout', () {
    final state = userState;
    expect(
      state.buffer(2),
      completion([isA<LoggedOut>()]),
    );
    setLogout();
  });
}
