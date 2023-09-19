import 'package:autlog_erp_front/app/core/core_module.dart';
import 'package:autlog_erp_front/app/ti/data/usuario_repository.dart';
import 'package:autlog_erp_front/app/ti/data/usuario_repository_api.dart';
import 'package:autlog_erp_front/app/ti/domain/reducers/usuario_reducer.dart';
import 'package:autlog_erp_front/app/ti/domain/routes/usuario_routes.dart';
import 'package:autlog_erp_front/app/ti/ui/usuarios_detalhes_screen.dart';
import 'package:autlog_erp_front/app/ti/ui/usuarios_screen.dart';
import 'package:flutter_modular/flutter_modular.dart';

class UsuarioModule extends Module {
  @override
  void binds(i) {
    i.add<UsuarioRepository>(UsuarioRepositoryApi.new);
    i.addSingleton<UsuarioReducer>(UsuarioReducer.new,
        config: BindConfig(
          onDispose: (value) => value.dispose(),
        ));
  }

  @override
  List<Module> get imports => [CoreModule()];

  @override
  void routes(r) {
    r.child(UsuarioRoutes.usuarios, child: (_) => const UsuariosScreen());
    r.child(UsuarioRoutes.usuarioDetalhes,
        child: (_) => UsuarioDetalhesScreen(
              usuario: r.args.data,
            ));
  }
}
