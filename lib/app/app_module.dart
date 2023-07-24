import 'package:autlog_erp_front/app/auth/auth_mudule.dart';
import 'package:autlog_erp_front/app/auth/domain/middlewares/auth_guard.dart';
import 'package:autlog_erp_front/app/auth/domain/routes/auth_routes.dart';
import 'package:autlog_erp_front/app/components/splash_screen.dart';
import 'package:autlog_erp_front/app/home/domain/routes/home_routes.dart';
import 'package:autlog_erp_front/app/home/home_module.dart';
import 'package:autlog_erp_front/app/home/ui/not_found_page_screen.dart';
import 'package:autlog_erp_front/app/services/dio_http_service.dart';
import 'package:autlog_erp_front/app/services/http_service.dart';
import 'package:flutter_modular/flutter_modular.dart';

class AppModule extends Module {
  @override
  List<Bind> get binds => [
        Bind.factory<HttpService>((i) => DioHttpService()),
      ];

  @override
  List<Module> get imports => [AuthModule()];

  @override
  List<ModularRoute> get routes => [
        ChildRoute('/', child: (_, __) => const SplashScreen()),
        ModuleRoute(HomeRoute.main,
            module: HomeModule(), guards: [AuthGuard()]),
        ModuleRoute(AuthRoute.main, module: AuthModule()),
        WildcardRoute(child: (_, __) => const NotFoundPageScreen()),
      ];
}
