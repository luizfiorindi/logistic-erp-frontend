import 'package:autlog_erp_front/app/core/core_module.dart';
import 'package:autlog_erp_front/app/ti/data/perfil_acessos_repository.dart';
import 'package:autlog_erp_front/app/ti/data/perfil_acessos_repository_api.dart';
import 'package:autlog_erp_front/app/ti/domain/reducers/perfil_acessos_reducer.dart';
import 'package:autlog_erp_front/app/ti/domain/routes/perfil_acessos_routes.dart';
import 'package:autlog_erp_front/app/ti/ui/perfil_acessos_detalhes_screen.dart';
import 'package:autlog_erp_front/app/ti/ui/perfil_acessos_screen.dart';
import 'package:flutter_modular/flutter_modular.dart';

class PerfilAcessosModule extends Module {
  @override
  List<Module> get imports => [CoreModule()];

  @override
  void binds(i) {
    i.add<PerfilAcessosRepository>(PerfilAcessosRepositoryAPI.new);
    i.addSingleton<PerfilAcessosReducer>(PerfilAcessosReducer.new,
        config: BindConfig(
          onDispose: (value) => value.dispose(),
        ));
  }

  @override
  void routes(r) {
    r.child(PerfilAcessosRoutes.perfis,
        child: (_) => const PerfilAcessosScreen());
    r.child(PerfilAcessosRoutes.perfilDetalhes,
        child: (_) => PerfilAcessosDetalhesScreen(perfil: r.args.data));
  }
}
