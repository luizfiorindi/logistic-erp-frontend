import 'package:autlog_erp_front/app/app_module.dart';
import 'package:autlog_erp_front/routes/home_module.dart';
import 'package:flutter/material.dart';
import 'package:flutter_modular/flutter_modular.dart';

void main() {
  runApp(ModularApp(module: AppModule(), child: const MainApp()));
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    Modular.setInitialRoute(HomeModule.mainRoute);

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
