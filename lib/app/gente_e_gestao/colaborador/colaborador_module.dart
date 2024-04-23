import 'package:autlog_erp_front/app/financeiro/financeiro_module.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/colaborador/domain/reducers/colaborador_reducer.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/colaborador/domain/routes/colaborador_routes.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/colaborador/ui/colaborador_detalhes_screen.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/colaborador/ui/colaborador_screen.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/gente_e_gestao_module.dart';
import 'package:flutter_modular/flutter_modular.dart';

class ColaboradorModule extends Module {
  @override
  List<Module> get imports => [GenteEGestaoModule(), FinanceiroModule()];

  @override
  void binds(i) {
    i.addSingleton<ColaboradorReducer>(
      ColaboradorReducer.new,
      config: BindConfig(
        onDispose: (value) => value.dispose(),
      ),
    );
  }

  @override
  void routes(r) {
    r.child(
      ColaboradorRoutes.colaborador,
      child: (_) => const ColaboradorScreen(),
    );
    r.child(
      ColaboradorRoutes.detalhes,
      child: (_) => ColaboradorDetalhesScreen(
        colaborador: r.args.data,
      ),
    );
  }
}
