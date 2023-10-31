import 'package:autlog_erp_front/app/core/core_module.dart';
import 'package:autlog_erp_front/app/ti/data/notificacao_usuario_repository.dart';
import 'package:autlog_erp_front/app/ti/data/notificacao_usuario_repository_api.dart';
import 'package:autlog_erp_front/app/ti/domain/reducers/notificacao_usuario_reducer.dart';
import 'package:autlog_erp_front/app/ti/domain/routes/notificacao_usuario_routes.dart';
import 'package:autlog_erp_front/app/ti/ui/notificacao_usuario_screen.dart';
import 'package:flutter_modular/flutter_modular.dart';

class NotificacaoUsuarioModule extends Module {
  @override
  void binds(i) {
    i.add<NotificacaoUsuarioRepository>(NotificacaoUsuarioRepositoryAPI.new);
    i.addSingleton<NotificacaoUsuarioReducer>(NotificacaoUsuarioReducer.new,
        config: BindConfig(
          onDispose: (value) => value.dispose(),
        ));
  }

  @override
  List<Module> get imports => [CoreModule()];

  @override
  void routes(r) {
    r.child('${NotificacaoUsuarioRoutes.notificacaoUsuario}/:idUsuario',
        child: (_) =>
            NotificacaoUsuarioScreen(idUsuario: r.args.params['idUsuario']));
  }
}
