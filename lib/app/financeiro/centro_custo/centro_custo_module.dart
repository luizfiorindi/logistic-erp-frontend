import 'package:autlog_erp_front/app/financeiro/centro_custo/domain/reducers/centro_custo_reducer.dart';
import 'package:autlog_erp_front/app/financeiro/centro_custo/domain/routes/centro_custo_routes.dart';
import 'package:autlog_erp_front/app/financeiro/centro_custo/ui/centro_custo_detalhes_screen.dart';
import 'package:autlog_erp_front/app/financeiro/centro_custo/ui/centro_custo_screen.dart';
import 'package:autlog_erp_front/app/financeiro/financeiro_module.dart';
import 'package:flutter_modular/flutter_modular.dart';

class CentroCustoModule extends Module {
  @override
  List<Module> get imports => [FinanceiroModule()];

  @override
  void binds(i) {
    i.addSingleton<CentroCustoReducer>(
      CentroCustoReducer.new,
      config: BindConfig(onDispose: (value) => value.dispose()),
    );
  }

  @override
  void routes(r) {
    r.child(
      CentroCustoRoutes.centroCusto,
      child: (_) => const CentroCustoScreen(),
    );
    r.child(CentroCustoRoutes.centroCustoDetalhes,
        child: (_) => CentroCustoDetalhesScreen(centroCusto: r.args.data));
  }
}
