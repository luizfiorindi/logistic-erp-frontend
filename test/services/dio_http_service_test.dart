import 'dart:convert';

import 'package:autlog_erp_front/app/services/dio_http_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Deve fazer uma chamada get', () async {
    final httpService = DioHttpService();
    final output = await httpService.get('https://www.google.com.br');
    expect(output.statusCode, 200);
  });

  test('Deve fazer uma chamada post', () async {
    final httpService = DioHttpService();
    var data = jsonEncode({'user': 'teste', 'pass': '1234'});
    final output = await httpService.post(
        'https://matriz.autlog.com.br/apiautlog/login', data, null);
    expect(output.statusCode, 200);
  });
}
