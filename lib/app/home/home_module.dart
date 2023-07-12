import 'package:autlog_erp_front/app/home/ui/home_screen.dart';
import 'package:flutter_modular/flutter_modular.dart';

class HomeModule extends Module {
  static const mainRoute = '/';
  static const home = '/home';

  @override
  List<ModularRoute> get routes => [
        ChildRoute(home, child: (context, args) => const HomeScreen()),
      ];
}
