import 'package:autlog_erp_front/app/financeiro/bancos/domain/reducers/banco_reducer.dart';
import 'package:autlog_erp_front/app/financeiro/bancos/domain/routes/banco_routes.dart';
import 'package:autlog_erp_front/app/financeiro/bancos/ui/banco_detalhes_screen.dart';
import 'package:autlog_erp_front/app/financeiro/bancos/ui/banco_screen.dart';
import 'package:autlog_erp_front/app/financeiro/financeiro_module.dart';
import 'package:flutter_modular/flutter_modular.dart';

class BancoModule extends Module {
  @override
  List<Module> get imports => [FinanceiroModule()];

  @override
  void binds(i) {
    i.addSingleton<BancoReducer>(BancoReducer.new,
        config: BindConfig(
          onDispose: (value) => value.dispose(),
        ));
  }

  @override
  void routes(r) {
    r.child(BancoRoutes.bancos, child: (_) => const BancoScreen());
    r.child(
      BancoRoutes.bancosDetalhes,
      child: (_) => BancoDetalhesScreen(
        banco: r.args.data,
      ),
    );
  }
}
