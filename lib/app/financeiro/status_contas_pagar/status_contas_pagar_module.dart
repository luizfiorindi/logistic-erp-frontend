import 'package:autlog_erp_front/app/financeiro/financeiro_module.dart';
import 'package:autlog_erp_front/app/financeiro/status_contas_pagar/domain/reducers/status_contas_pagar_reducer.dart';
import 'package:autlog_erp_front/app/financeiro/status_contas_pagar/domain/routes/status_contas_pagar_routes.dart';
import 'package:autlog_erp_front/app/financeiro/status_contas_pagar/ui/status_contas_pagar_detalhes_screen.dart';
import 'package:autlog_erp_front/app/financeiro/status_contas_pagar/ui/status_contas_pagar_screen.dart';
import 'package:flutter_modular/flutter_modular.dart';

class StatusContasPagarModule extends Module {
  @override
  List<Module> get imports => [FinanceiroModule()];

  @override
  void binds(i) {
    i.addSingleton<StatusContasPagarReducer>(
      StatusContasPagarReducer.new,
      config: BindConfig(
        onDispose: (value) => value.dispose(),
      ),
    );
  }

  @override
  void routes(r) {
    r.child(
      StatusContasPagarRoutes.statusContasPagar,
      child: (_) => const StatusContasPagarScreen(),
    );
    r.child(
      StatusContasPagarRoutes.detalhes,
      child: (context) => StatusContasPagarDetalhesScreen(
        statusContasPagar: r.args.data,
      ),
    );
  }
}
