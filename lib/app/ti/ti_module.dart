import 'package:autlog_erp_front/app/ti/domain/modules/usuario_module.dart';
import 'package:autlog_erp_front/app/ti/domain/routes/usuario_routes.dart';
import 'package:flutter_modular/flutter_modular.dart';

class TIModule extends Module {
  @override
  void routes(r) {
    r.module(UsuarioRoutes.main, module: UsuarioModule());
  }
}
