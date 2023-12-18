import 'package:autlog_erp_front/app/financeiro/financeiro_module.dart';
import 'package:autlog_erp_front/app/financeiro/plano_contas/domain/reducers/plano_contas_reducer.dart';
import 'package:autlog_erp_front/app/financeiro/plano_contas/domain/routes/plano_contas_routes.dart';
import 'package:autlog_erp_front/app/financeiro/plano_contas/ui/plano_contas_detalhes_screen.dart';
import 'package:autlog_erp_front/app/financeiro/plano_contas/ui/plano_contas_screen.dart';
import 'package:flutter_modular/flutter_modular.dart';

class PlanoContasModule extends Module {
  @override
  List<Module> get imports => [FinanceiroModule()];

  @override
  void binds(i) {
    i.addSingleton<PlanoContasReducer>(
      PlanoContasReducer.new,
      config: BindConfig(
        onDispose: (value) => value.dispose(),
      ),
    );
  }

  @override
  void routes(r) {
    r.child(
      PlanoContasRoutes.planoContas,
      child: (_) => const PlanoContasScreen(),
    );
    r.child(
      PlanoContasRoutes.planoContasDetalhes,
      child: (_) => PlanoContasDetalhesScreen(
        planoContas: r.args.data,
      ),
    );
  }
}
