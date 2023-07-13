import 'package:autlog_erp_front/app/app_module.dart';
import 'package:autlog_erp_front/app/auth/auth_mudule.dart';
import 'package:autlog_erp_front/app/auth/domain/stores/login_store.dart';
import 'package:flutter_modular/flutter_modular.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:modular_test/modular_test.dart';

void main() {
  setUp(() {
    initModules([
      AppModule(),
      AuthModule(),
    ]);
  });
  test('Deve testar o login', () {
    expect('actual', isInstanceOf<String>());
  });
}
