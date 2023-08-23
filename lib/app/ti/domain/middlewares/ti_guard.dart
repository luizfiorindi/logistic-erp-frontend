import 'dart:async';
import 'package:autlog_erp_front/app/auth/domain/atoms/auth_atoms.dart';
import 'package:autlog_erp_front/app/home/domain/routes/home_routes.dart';
import 'package:flutter_modular/flutter_modular.dart';

class TIGuard extends RouteGuard {
  TIGuard() : super(redirectTo: '${HomeRoute.main}${HomeRoute.home}');
  @override
  FutureOr<bool> canActivate(String path, ParallelRoute route) {
    final authUser = user.value;
    return authUser != null && authUser.acessos!.menuTi;
  }
}
