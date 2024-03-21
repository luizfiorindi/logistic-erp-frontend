import 'package:autlog_erp_front/app/gente_e_gestao/gente_e_gestao_module.dart';

import 'package:autlog_erp_front/app/gente_e_gestao/status_colaborador/domain/reducers/status_colaborador_reducer.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/status_colaborador/domain/routes/status_colaborador_routes.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/status_colaborador/ui/status_colaborador_detalhes_screen.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/status_colaborador/ui/status_colaborador_screen.dart';
import 'package:flutter_modular/flutter_modular.dart';

class StatusColaboradorModule extends Module {
  @override
  List<Module> get imports => [GenteEGestaoModule()];

  @override
  void binds(i) {
    i.addSingleton<StatusColaboradorReducer>(
      StatusColaboradorReducer.new,
      config: BindConfig(
        onDispose: (value) => value.dispose(),
      ),
    );
  }

  @override
  void routes(r) {
    r.child(
      StatusColaboradorRoutes.statusColaborador,
      child: (_) => const StatusColaboradorScreen(),
    );

    r.child(
      StatusColaboradorRoutes.statusColaboradorDetalhes,
      child: (context) => StatusColaboradorDetalhesScreen(
        statusColaborador: r.args.data,
      ),
    );
  }
}
