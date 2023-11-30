import 'package:autlog_erp_front/app/core/core_module.dart';
import 'package:autlog_erp_front/app/financeiro/conta_bancaria/data/conta_bancaria_repository.dart';
import 'package:autlog_erp_front/app/financeiro/conta_bancaria/data/conta_bancaria_repository_api.dart';
import 'package:autlog_erp_front/app/financeiro/conta_bancaria/domain/reducers/conta_bancaria_reducer.dart';
import 'package:autlog_erp_front/app/financeiro/conta_bancaria/domain/routes/conta_bancaria_routes.dart';
import 'package:autlog_erp_front/app/financeiro/conta_bancaria/ui/conta_bancaria_detalhes_screen.dart';
import 'package:autlog_erp_front/app/financeiro/conta_bancaria/ui/conta_bancaria_screen.dart';
import 'package:flutter_modular/flutter_modular.dart';

class ContaBancariaModule extends Module {
  @override
  List<Module> get imports => [CoreModule()];

  @override
  void binds(i) {
    i.add<ContaBancariaRepository>(ContaBancariaRepositoryAPI.new);
    i.addSingleton<ContaBancariaReducer>(
      ContaBancariaReducer.new,
      config: BindConfig(
        onDispose: (value) => value.dispose(),
      ),
    );
  }

  @override
  void routes(r) {
    r.child(
      ContaBancariaRoutes.contaBancaria,
      child: (_) => const ContaBancariaScreen(),
    );
    r.child(
      ContaBancariaRoutes.contaBancariaDetalhes,
      child: (_) => ContaBancariaDetalhesScreen(contaBancaria: r.args.data),
    );
  }
}
