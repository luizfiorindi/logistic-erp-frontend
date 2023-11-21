import 'package:autlog_erp_front/app/core/core_module.dart';
import 'package:autlog_erp_front/app/financeiro/bancos/data/banco_repository.dart';
import 'package:autlog_erp_front/app/financeiro/bancos/data/banco_repository_api.dart';
import 'package:autlog_erp_front/app/financeiro/bancos/domain/reducers/banco_reducer.dart';
import 'package:autlog_erp_front/app/financeiro/bancos/domain/routes/banco_routes.dart';
import 'package:autlog_erp_front/app/financeiro/bancos/ui/banco_detalhes_screen.dart';
import 'package:autlog_erp_front/app/financeiro/bancos/ui/banco_screen.dart';
import 'package:flutter_modular/flutter_modular.dart';

class BancoModule extends Module {
  @override
  List<Module> get imports => [CoreModule()];

  @override
  void binds(i) {
    i.add<BancoRepository>(BancoRepositoryAPI.new);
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
