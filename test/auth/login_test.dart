import 'dart:math';

import 'package:autlog_erp_front/app/auth/domain/entities/login.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late Login login;
  setUp(() => login = Login.empty());

  test('Deve salvar os campos usuário e senha', () {
    login.setIdUsuario('user.test');
    login.setSenha('12356');
    final idUsuario = login.idUsuario;
    final senha = login.senha;
    expect(idUsuario.toString(), 'user.test');
    expect(senha.toString(), '12356');
  });

  test('Deve converter Login para Json', () {
    login.setIdUsuario('user.test');
    login.setSenha('12356');
    final loginJson = login.toJson();
    expect(loginJson['id_usuario'], 'user.test');
    expect(loginJson['senha'], '12356');
  });

  test('Deve converter Json para Login', () {
    final json = {
      'access_token': 'sdkjdkjdlakj44',
      'refresh_token': 'kfjlkjfslkjf43'
    };
    final login = Login.fromJson(json);
    expect(login.accessToken, 'sdkjdkjdlakj44');
    expect(login.refreshToken, 'kfjlkjfslkjf43');
  });
}
