import 'package:autlog_erp_front/app/gente_e_gestao/gente_e_gestao_module.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_contrato/domain/reducers/tipo_contrato_reducer.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_contrato/domain/routes/tipo_contrato_routes.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_contrato/ui/tipo_contrato_detalhes_screen.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_contrato/ui/tipo_contrato_screen.dart';
import 'package:flutter_modular/flutter_modular.dart';

class TipoContratoModule extends Module {
  @override
  List<Module> get imports => [GenteEGestaoModule()];

  @override
  void binds(i) {
    i.addSingleton<TipoContratoReducer>(
      TipoContratoReducer.new,
      config: BindConfig(
        onDispose: (value) => value.dispose(),
      ),
    );
  }

  @override
  void routes(r) {
    r.child(
      TipoContratoRoutes.tipoContrato,
      child: (_) => const TipoContratoScreen(),
    );

    r.child(
      TipoContratoRoutes.tipoContratoDetalhes,
      child: (_) => TipoContratoDetalhesScreen(
        tipoContrato: r.args.data,
      ),
    );
  }
}
