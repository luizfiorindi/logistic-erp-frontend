import 'package:autlog_erp_front/app/core/core_module.dart';
import 'package:autlog_erp_front/app/ti/data/perfil_usuario_repository.dart';
import 'package:autlog_erp_front/app/ti/data/perfil_usuario_repository_api.dart';
import 'package:autlog_erp_front/app/ti/domain/reducers/perfil_usuario_reducer.dart';
import 'package:autlog_erp_front/app/ti/domain/routes/perfil_usuario_routes.dart';
import 'package:autlog_erp_front/app/ti/ui/perfil_usuario_screen.dart';
import 'package:flutter_modular/flutter_modular.dart';

class PerfilUsuarioModule extends Module {
  @override
  void binds(i) {
    i.add<PerfilUsuarioRepository>(PerfilUsuarioRepositoryAPI.new);
    i.addSingleton<PerfilUsuarioReducer>(PerfilUsuarioReducer.new,
        config: BindConfig(
          onDispose: (value) => value.dispose(),
        ));
  }

  @override
  List<Module> get imports => [CoreModule()];

  @override
  void routes(r) {
    r.child('${PerfilUsuarioRoutes.perfilUsuario}/:idUsuario',
        child: (_) =>
            PerfilUsuarioScreen(idUsuario: r.args.params['idUsuario']));
  }
}
