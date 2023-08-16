import 'dart:async';
import 'package:autlog_erp_front/app/auth/domain/stores/auth_store.dart';
import 'package:autlog_erp_front/app/home/domain/routes/home_routes.dart';
import 'package:flutter_modular/flutter_modular.dart';

class TIGuard extends RouteGuard {
  TIGuard() : super(redirectTo: '${HomeRoute.main}${HomeRoute.home}');
  @override
  FutureOr<bool> canActivate(String path, ParallelRoute route) {
    final user = Modular.get<AuthStore>().user;
    return user != null && user.acessos!.menuTi;
  }
}
