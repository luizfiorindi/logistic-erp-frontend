import 'package:autlog_erp_front/app/auth/auth_mudule.dart';
import 'package:autlog_erp_front/app/auth/domain/middlewares/auth_guard.dart';
import 'package:autlog_erp_front/app/auth/domain/routes/auth_routes.dart';
import 'package:autlog_erp_front/app/components/splash_screen.dart';
import 'package:autlog_erp_front/app/home/domain/routes/home_routes.dart';
import 'package:autlog_erp_front/app/home/home_module.dart';
import 'package:autlog_erp_front/app/home/ui/not_found_page_screen.dart';
import 'package:autlog_erp_front/app/services/dio_http_service.dart';
import 'package:autlog_erp_front/app/services/http_service.dart';
import 'package:autlog_erp_front/app/ti/domain/middlewares/ti_guard.dart';
import 'package:autlog_erp_front/app/ti/domain/routes/ti_routes.dart';
import 'package:autlog_erp_front/app/ti/ti_module.dart';
import 'package:flutter_modular/flutter_modular.dart';

class AppModule extends Module {
  @override
  void binds(i) {
    i.add<HttpService>(DioHttpService.new);
  }

  @override
  List<Module> get imports => [AuthModule()];

  @override
  void routes(r) {
    r.child('/', child: (_) => const SplashScreen());
    r.module(HomeRoute.main, module: HomeModule(), guards: [AuthGuard()]);
    r.module(AuthRoute.main, module: AuthModule());
    r.module(TiRoutes.main,
        module: TIModule(), guards: [AuthGuard(), TIGuard()]);
    r.wildcard(child: (_) => const NotFoundPageScreen());
  }
}
