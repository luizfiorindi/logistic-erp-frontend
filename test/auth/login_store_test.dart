import 'package:autlog_erp_front/app/app_module.dart';
import 'package:autlog_erp_front/app/auth/auth_mudule.dart';
import 'package:autlog_erp_front/app/auth/data/auth_repository.dart';
import 'package:autlog_erp_front/app/auth/domain/auth_user.dart';
import 'package:autlog_erp_front/app/auth/domain/states/login_state.dart';
import 'package:autlog_erp_front/app/auth/domain/stores/auth_store.dart';
import 'package:autlog_erp_front/app/auth/domain/stores/login_store.dart';
import 'package:flutter_modular/flutter_modular.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:modular_test/modular_test.dart';

class MockRepository extends Mock implements AuthRepository {}

void main() {
  final authRepositoryMock = MockRepository();

  setUpAll(() {
    initModules([
      AppModule(),
      AuthModule(),
    ], replaceBinds: [
      Bind.factory<AuthRepository>((i) => authRepositoryMock),
    ]);
    when(
      () => authRepositoryMock.getLogin('user.teste', '1234'),
    ).thenAnswer((_) async => AuthUser(
        usuario: 'user.teste',
        accessToken: 'djfhdgfhdj',
        refreshToken: 'jdjfuejdb',
        acessos: {}));
    when(
      () => authRepositoryMock.getLogin('invalid.teste', '0000'),
    ).thenThrow(Exception('Usuário e ou senha inválidos'));
  });

  test('Deve fazer o login com usuário válido', () async {
    LoginStore loginAuth = Modular.get<LoginStore>();
    AuthStore authStore = Modular.get<AuthStore>();
    await loginAuth.setLogin('user.teste', '1234');
    expect(loginAuth.state, isInstanceOf<LoginSuccess>());
    expect(authStore.user, isNotNull);
  });

  test('Não deve fazer um login com usuário inválido', () async {
    LoginStore loginAuth = Modular.get<LoginStore>();
    await loginAuth.setLogin('invalid.teste', '0000');
    expect(loginAuth.state, isInstanceOf<LoginFailure>());
  });
}
