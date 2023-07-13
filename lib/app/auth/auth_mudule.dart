import 'package:autlog_erp_front/app/auth/ui/login_screen.dart';
import 'package:autlog_erp_front/app/auth/domain/stores/login_store.dart';
import 'package:flutter_modular/flutter_modular.dart';

class AuthModule extends Module {
  @override
  List<Bind> get binds => [
        Bind.lazySingleton((i) => LoginStore()),
      ];

  static const mainRoute = '/auth';
  static const login = '/login';

  @override
  List<ModularRoute> get routes => [
        ChildRoute(login, child: (context, args) => const LoginScreen()),
      ];
}
