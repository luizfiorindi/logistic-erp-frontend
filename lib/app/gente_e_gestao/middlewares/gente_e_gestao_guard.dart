import 'dart:async';

import 'package:autlog_erp_front/app/auth/domain/atoms/auth_atoms.dart';
import 'package:flutter_modular/flutter_modular.dart';

class GenteEGestaoGuard extends RouteGuard {
  @override
  FutureOr<bool> canActivate(String path, ParallelRoute route) {
    final authUser = user.value;
    bool canAtivate = authUser != null && authUser.acessos!.menuRh;
    return canAtivate;
  }
}
