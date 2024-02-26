import 'package:autlog_erp_front/app/gente_e_gestao/gente_e_gestao_module.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_conta/domain/reducers/tipo_conta_reducer.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_conta/domain/routes/tipo_conta_routes.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_conta/ui/tipo_conta_detalhes_screen.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_conta/ui/tipo_conta_screen.dart';
import 'package:flutter_modular/flutter_modular.dart';

class TipoContaModule extends Module {
  @override
  List<Module> get imports => [GenteEGestaoModule()];

  @override
  void binds(i) {
    i.addSingleton<TipoContaReducer>(
      TipoContaReducer.new,
      config: BindConfig(
        onDispose: (value) => value.dispose(),
      ),
    );
  }

  @override
  void routes(r) {
    r.child(
      TipoContaRoutes.tipoConta,
      child: (_) => const TipoContaScreen(),
    );

    r.child(
      TipoContaRoutes.tipoContaDetalhes,
      child: (_) => TipoContaDetalhesScreen(tipoConta: r.args.data),
    );
  }
}
