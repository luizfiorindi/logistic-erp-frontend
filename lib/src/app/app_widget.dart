import 'package:flutter/material.dart';
import 'package:flutter_modular/flutter_modular.dart';

import '../home/home_module.dart';

class AppWidget extends StatelessWidget {
  const AppWidget({super.key});

  @override
  Widget build(BuildContext context) {
    Modular.setInitialRoute(HomeModule.home);

    return MaterialApp.router(
      title: 'Autlog ERP',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromRGBO(22, 60, 117, 1.0),
          brightness: Brightness.light,
        ),
        primaryColor: const Color.fromRGBO(22, 60, 117, 1.0),
      ),
      routeInformationParser: Modular.routeInformationParser,
      routerDelegate: Modular.routerDelegate,
    );
  }
}
