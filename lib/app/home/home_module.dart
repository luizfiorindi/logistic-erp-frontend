import 'package:autlog_erp_front/app/home/domain/routes/home_routes.dart';
import 'package:autlog_erp_front/app/home/ui/home_screen.dart';
import 'package:flutter_modular/flutter_modular.dart';

class HomeModule extends Module {
  @override
  List<ModularRoute> get routes => [
        ChildRoute(HomeRoute.home, child: (_, __) => const HomeScreen()),
      ];
}
