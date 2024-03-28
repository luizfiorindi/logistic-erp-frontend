import 'package:autlog_erp_front/app/gente_e_gestao/gente_e_gestao_module.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_salario/domain/reducers/tipo_salario_reducer.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_salario/domain/routes/tipo_salario_routes.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_salario/ui/tipo_salario_detalhes_screen.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_salario/ui/tipo_salario_screen.dart';
import 'package:flutter_modular/flutter_modular.dart';

class TipoSalarioModule extends Module {
  @override
  List<Module> get imports => [GenteEGestaoModule()];

  @override
  void binds(i) {
    i.addSingleton<TipoSalarioReducer>(
      TipoSalarioReducer.new,
      config: BindConfig(
        onDispose: (value) => value.dispose(),
      ),
    );
  }

  @override
  void routes(r) {
    r.child(
      TipoSalarioRoutes.tipoSalario,
      child: (_) => const TipoSalarioScreen(),
    );
    r.child(
      TipoSalarioRoutes.tipoSalarioDetalhes,
      child: (_) => TipoSalarioDetalhesScreen(
        tipoSalario: r.args.data,
      ),
    );
  }
}
