import 'package:autlog_erp_front/app/gente_e_gestao/genero/domain/reducers/genero_reducer.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/genero/domain/routes/genero_routes.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/genero/ui/genero_detalhes_screen.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/genero/ui/genero_screen.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/gente_e_gestao_module.dart';
import 'package:flutter_modular/flutter_modular.dart';

class GeneroModule extends Module {
  @override
  List<Module> get imports => [GenteEGestaoModule()];

  @override
  void binds(i) {
    i.addSingleton<GeneroReducer>(
      GeneroReducer.new,
      config: BindConfig(
        onDispose: (value) => value.dispose(),
      ),
    );
  }

  @override
  void routes(r) {
    r.child(
      GeneroRoutes.genero,
      child: (_) => const GeneroScreen(),
    );
    r.child(
      GeneroRoutes.generoDetalhes,
      child: (_) => GeneroDetalhesScreen(genero: r.args.data),
    );
  }
}
