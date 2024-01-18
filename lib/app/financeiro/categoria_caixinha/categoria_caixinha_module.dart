import 'package:autlog_erp_front/app/financeiro/categoria_caixinha/domain/reducers/categoria_caixinha_reducer.dart';
import 'package:autlog_erp_front/app/financeiro/categoria_caixinha/domain/routes/categoria_caixinha_routes.dart';
import 'package:autlog_erp_front/app/financeiro/categoria_caixinha/ui/categoria_caixinha_detalhes_screen.dart';
import 'package:autlog_erp_front/app/financeiro/categoria_caixinha/ui/categoria_caixinha_screen.dart';
import 'package:autlog_erp_front/app/financeiro/financeiro_module.dart';
import 'package:flutter_modular/flutter_modular.dart';

class CategoriaCaixinhaModule extends Module {
  @override
  List<Module> get imports => [FinanceiroModule()];

  @override
  void binds(Injector i) {
    i.addSingleton<CategoriaCaixinhaReducer>(
      CategoriaCaixinhaReducer.new,
      config: BindConfig(
        onDispose: (reducer) => reducer.dispose(),
      ),
    );
  }

  @override
  void routes(RouteManager r) {
    r.child(
      CategoriaCaixinhaRoutes.categoriaCaixinha,
      child: (_) => const CategoriaCaixinhaScreen(),
    );
    r.child(
      CategoriaCaixinhaRoutes.categoriaCaixinhaDetalhes,
      child: (_) => CategoriaCaixinhaDetalhesScreen(
        categoria: r.args.data,
      ),
    );
  }
}
