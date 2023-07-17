import 'package:autlog_erp_front/app/auth/auth_mudule.dart';
import 'package:autlog_erp_front/app/home/home_module.dart';
import 'package:autlog_erp_front/app/home/ui/not_found_page_screen.dart';
import 'package:flutter_modular/flutter_modular.dart';

class AppModule extends Module {
  @override
  List<Bind> get binds => [];

  @override
  List<Module> get imports => [AuthModule()];

  @override
  List<ModularRoute> get routes => [
        ModuleRoute(HomeModule.mainRoute, module: HomeModule()),
        ModuleRoute(AuthModule.mainRoute, module: AuthModule()),
        WildcardRoute(child: (context, args) => const NotFoundPageScreen()),
      ];
}
