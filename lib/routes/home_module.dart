import 'package:autlog_erp_front/screens/home_screen.dart';
import 'package:flutter_modular/flutter_modular.dart';

class HomeModule extends Module {
  @override
  List<Bind> get binds => [];

  static const mainRoute = '/';

  @override
  List<ModularRoute> get routes => [
        ChildRoute(mainRoute, child: (context, args) => const HomeScreen()),
      ];
}
