import 'dart:convert';

import 'package:autlog_erp_front/app/app_module.dart';
import 'package:autlog_erp_front/app/auth/auth_mudule.dart';
import 'package:autlog_erp_front/app/auth/data/models/auth_user.dart';
import 'package:autlog_erp_front/app/auth/domain/stores/auth_store.dart';
import 'package:autlog_erp_front/app/services/http_service.dart';
import 'package:flutter_modular/flutter_modular.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Modular.bindModule(AppModule());
  Modular.bindModule(AuthModule());

  test('Deve fazer uma chamada get', () async {
    final httpService = Modular.get<HttpService>();
    final output = await httpService.get('https://www.google.com.br');
    expect(output.statusCode, 200);
  });

  test('Deve fazer uma chamada post', () async {
    final httpService = Modular.get<HttpService>();
    var data = jsonEncode({'user': 'teste', 'pass': '1234'});
    final output = await httpService.post(
        'https://matriz.autlog.com.br/apiautlog/login', data, null);
    expect(output.statusCode, 200);
  });

  test('Deve testar o interception do Dio', () async {
    final authStore = Modular.get<AuthStore>();
    final httpService = Modular.get<HttpService>();
    authStore.setLogin(AuthUser(
        usuario: 'teste', accessToken: '123456', refreshToken: '654321'));
    final output = await httpService.get('https://www.google.com.br');
    expect(output.statusCode, 200);
  });
}
