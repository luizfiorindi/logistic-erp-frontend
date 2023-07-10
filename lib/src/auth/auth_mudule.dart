import 'package:autlog_erp_front/src/auth/login_screen.dart';
import 'package:flutter_modular/flutter_modular.dart';

class AuthModule extends Module {
  @override
  List<Bind> get binds => [];

  static const mainRoute = '/auth';
  static const login = '/login';

  @override
  List<ModularRoute> get routes => [
        ChildRoute(login, child: (context, args) => const LoginScreen()),
      ];
}
