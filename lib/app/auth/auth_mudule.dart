import 'package:autlog_erp_front/app/auth/data/auth_repository.dart';
import 'package:autlog_erp_front/app/auth/data/auth_repository_api.dart';
import 'package:autlog_erp_front/app/auth/domain/routes/auth_routes.dart';
import 'package:autlog_erp_front/app/auth/domain/stores/alterar_senha_store.dart';
import 'package:autlog_erp_front/app/auth/domain/stores/auth_store.dart';
import 'package:autlog_erp_front/app/auth/ui/altera_senha_screen.dart';
import 'package:autlog_erp_front/app/auth/ui/login_screen.dart';
import 'package:autlog_erp_front/app/auth/domain/stores/login_store.dart';
import 'package:autlog_erp_front/app/auth/ui/logout_screen.dart';
import 'package:flutter_modular/flutter_modular.dart';

class AuthModule extends Module {
  @override
  List<Bind> get binds => [
        Bind.singleton((i) => AuthStore(), export: true),
        Bind.factory<AuthRepository>((i) => AuthRepositoryAPI()),
        Bind.lazySingleton((i) => LoginStore(i(), i())),
        Bind.lazySingleton((i) => AlterarSenhaStore(i())),
      ];

  @override
  List<ModularRoute> get routes => [
        ChildRoute(AuthRoute.login, child: (_, __) => const LoginScreen()),
        ChildRoute(AuthRoute.logout, child: (_, __) => const LogOutScreen()),
        ChildRoute(AuthRoute.alteraSenha,
            child: (_, __) => const AlteraSenhaScreen()),
      ];
}
