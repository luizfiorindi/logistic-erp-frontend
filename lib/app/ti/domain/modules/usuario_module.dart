import 'package:autlog_erp_front/app/ti/data/usuario_repository.dart';
import 'package:autlog_erp_front/app/ti/data/usuario_repository_api.dart';
import 'package:autlog_erp_front/app/ti/domain/routes/usuario_routes.dart';
import 'package:autlog_erp_front/app/ti/domain/stores/usuario_detalhes_store.dart';
import 'package:autlog_erp_front/app/ti/domain/stores/usuario_store.dart';
import 'package:autlog_erp_front/app/ti/ui/usuarios_detalhes_screen.dart';
import 'package:autlog_erp_front/app/ti/ui/usuarios_screen.dart';
import 'package:flutter_modular/flutter_modular.dart';

class UsuarioModule extends Module {
  @override
  void binds(i) {
    i.add<UsuarioRepository>(UsuarioRepositoryApi.new);
    i.addLazySingleton<UsuarioStore>(UsuarioStore.new);
    i.add<UsuarioDetalhesStore>(UsuarioDetalhesStore.new);
  }

  @override
  void routes(r) {
    r.child(UsuarioRoutes.usuarios, child: (_) => const UsuariosScreen());
    r.child(UsuarioRoutes.usuarioDetalhes,
        child: (_) => UsuarioDetalhesScreen(
              usuario: r.args.data,
            ));
  }
}
