import 'package:asp/asp.dart';
import 'package:autlog_erp_front/app/app_module.dart';
import 'package:autlog_erp_front/app/app_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_modular/flutter_modular.dart';

Future main() async {
  await dotenv.load(fileName: '.env');
  runApp(ModularApp(
    module: AppModule(),
    child: const RxRoot(
      child: AppWidget(),
    ),
  ));
}
