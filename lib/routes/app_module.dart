import 'package:autlog_erp_front/routes/auth_mudule.dart';
import 'package:autlog_erp_front/routes/home_module.dart';
import 'package:autlog_erp_front/screens/not_found_page_screen.dart';
import 'package:flutter_modular/flutter_modular.dart';

class AppModule extends Module {
  @override
  List<Bind> get binds => [];

  @override
  List<ModularRoute> get routes => [
        ModuleRoute('/', module: HomeModule()),
        ModuleRoute('/auth', module: AuthModule()),
        WildcardRoute(child: (context, args) => const NotFoundPageScreen()),
      ];
}
