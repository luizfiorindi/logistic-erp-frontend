import 'package:autlog_erp_front/src/home/home_screen.dart';
import 'package:flutter_modular/flutter_modular.dart';

class HomeModule extends Module {
  static const mainRoute = '/home';
  static const home = '/';

  @override
  List<ModularRoute> get routes => [
        ChildRoute(home, child: (context, args) => const HomeScreen()),
      ];
}
