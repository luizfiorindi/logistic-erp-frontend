import 'package:autlog_erp_front/app/ti/domain/modules/notificacao_usuario_module.dart';
import 'package:autlog_erp_front/app/ti/domain/modules/perfil_acesso_module.dart';
import 'package:autlog_erp_front/app/ti/domain/modules/perfil_usuario_module.dart';
import 'package:autlog_erp_front/app/ti/domain/modules/usuario_module.dart';
import 'package:autlog_erp_front/app/ti/domain/routes/notificacao_usuario_routes.dart';
import 'package:autlog_erp_front/app/ti/domain/routes/perfil_acessos_routes.dart';
import 'package:autlog_erp_front/app/ti/domain/routes/perfil_usuario_routes.dart';
import 'package:autlog_erp_front/app/ti/domain/routes/usuario_routes.dart';
import 'package:flutter_modular/flutter_modular.dart';

class TIModule extends Module {
  @override
  void routes(r) {
    r.module(UsuarioRoutes.main, module: UsuarioModule());
    r.module(PerfilAcessosRoutes.main, module: PerfilAcessosModule());
    r.module(PerfilUsuarioRoutes.main, module: PerfilUsuarioModule());
    r.module(NotificacaoUsuarioRoutes.main, module: NotificacaoUsuarioModule());
  }
}
