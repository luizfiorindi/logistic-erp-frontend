import 'package:autlog_erp_front/app/financeiro/caixinha/data/caixinha_repository.dart';
import 'package:autlog_erp_front/app/financeiro/caixinha/data/caixinha_repository_api.dart';
import 'package:autlog_erp_front/app/financeiro/caixinha/domain/reducers/caixinha_reducer.dart';
import 'package:autlog_erp_front/app/financeiro/caixinha/domain/routes/caixinha_routes.dart';
import 'package:autlog_erp_front/app/financeiro/caixinha/ui/caixinha_lancamento_screen.dart';
import 'package:autlog_erp_front/app/financeiro/caixinha/ui/caixinha_screen.dart';
import 'package:autlog_erp_front/app/financeiro/financeiro_module.dart';
import 'package:flutter_modular/flutter_modular.dart';

class CaixinhaModule extends Module {
  @override
  List<Module> get imports => [FinanceiroModule()];

  @override
  void binds(i) {
    i.add<CaixinhaRepository>(CaixinhaRepositoryAPI.new);
    i.addSingleton<CaixinhaReducer>(
      CaixinhaReducer.new,
      config: BindConfig(
        onDispose: (reducer) => reducer.dispose(),
      ),
    );
  }

  @override
  void routes(r) {
    r.child(
      CaixinhaRoutes.consultaCaixinha,
      child: (_) => const CaixinhaScreen(),
    );

    r.child(
      CaixinhaRoutes.lancamentoCaixinha,
      child: (_) => CaixinhaLancamentoScreen(data: r.args.data),
    );
  }
}
