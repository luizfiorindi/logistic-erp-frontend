import 'dart:async';

import 'package:autlog_erp_front/app/auth/domain/atoms/auth_atoms.dart';
import 'package:autlog_erp_front/app/auth/domain/routes/auth_routes.dart';
import 'package:autlog_erp_front/app/auth/domain/states/auth_state.dart';
import 'package:flutter_modular/flutter_modular.dart';

class AuthGuard extends RouteGuard {
  AuthGuard() : super(redirectTo: '${AuthRoute.main}${AuthRoute.login}');

  @override
  FutureOr<bool> canActivate(String path, ParallelRoute route) {
    return userState.value is LoggedIn;
  }
}
