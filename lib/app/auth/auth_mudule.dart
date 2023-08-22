import 'package:autlog_erp_front/app/auth/data/auth_repository.dart';
import 'package:autlog_erp_front/app/auth/data/auth_repository_api.dart';
import 'package:autlog_erp_front/app/auth/domain/reducers/auth_reducer.dart';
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
  void binds(i) {
    i.addLazySingleton(LoginStore.new);
    i.addLazySingleton(AlterarSenhaStore.new);
  }

  @override
  void exportedBinds(i) {
    i.addSingleton(AuthStore.new);
    i.add<AuthRepository>(AuthRepositoryAPI.new);
    i.addSingleton(AuthReducer.new);
  }

  @override
  void routes(r) {
    r.child(AuthRoute.login, child: (_) => const LoginScreen());
    r.child(AuthRoute.logout, child: (_) => const LogOutScreen());
    r.child(AuthRoute.alteraSenha, child: (_) => const AlteraSenhaScreen());
  }
}
