import 'package:autlog_erp_front/app/core/core_module.dart';
import 'package:autlog_erp_front/app/financeiro/bancos/banco_module.dart';
import 'package:autlog_erp_front/app/financeiro/bancos/data/banco_repository.dart';
import 'package:autlog_erp_front/app/financeiro/bancos/data/banco_repository_api.dart';
import 'package:autlog_erp_front/app/financeiro/bancos/domain/routes/banco_routes.dart';
import 'package:autlog_erp_front/app/financeiro/caixinha/caixinha_module.dart';
import 'package:autlog_erp_front/app/financeiro/caixinha/domain/routes/caixinha_routes.dart';
import 'package:autlog_erp_front/app/financeiro/categoria_caixinha/categoria_caixinha_module.dart';
import 'package:autlog_erp_front/app/financeiro/categoria_caixinha/data/categoria_caixinha_repository.dart';
import 'package:autlog_erp_front/app/financeiro/categoria_caixinha/data/categoria_caixinha_repository_api.dart';
import 'package:autlog_erp_front/app/financeiro/categoria_caixinha/domain/routes/categoria_caixinha_routes.dart';
import 'package:autlog_erp_front/app/financeiro/centro_custo/centro_custo_module.dart';
import 'package:autlog_erp_front/app/financeiro/centro_custo/data/centro_custo_repository.dart';
import 'package:autlog_erp_front/app/financeiro/centro_custo/data/centro_custo_repository_api.dart';
import 'package:autlog_erp_front/app/financeiro/centro_custo/domain/routes/centro_custo_routes.dart';
import 'package:autlog_erp_front/app/financeiro/conta_bancaria/conta_bancaria_module.dart';
import 'package:autlog_erp_front/app/financeiro/conta_bancaria/data/conta_bancaria_repository.dart';
import 'package:autlog_erp_front/app/financeiro/conta_bancaria/data/conta_bancaria_repository_api.dart';
import 'package:autlog_erp_front/app/financeiro/conta_bancaria/domain/routes/conta_bancaria_routes.dart';
import 'package:autlog_erp_front/app/financeiro/plano_contas/data/plano_contas_repository.dart';
import 'package:autlog_erp_front/app/financeiro/plano_contas/data/plano_contas_repository_api.dart';
import 'package:autlog_erp_front/app/financeiro/plano_contas/domain/routes/plano_contas_routes.dart';
import 'package:autlog_erp_front/app/financeiro/plano_contas/plano_contas_module.dart';
import 'package:autlog_erp_front/app/financeiro/status_contas_pagar/data/status_contas_pagar_repository.dart';
import 'package:autlog_erp_front/app/financeiro/status_contas_pagar/data/status_contas_pagar_repository_api.dart';
import 'package:autlog_erp_front/app/financeiro/status_contas_pagar/domain/routes/status_contas_pagar_routes.dart';
import 'package:autlog_erp_front/app/financeiro/status_contas_pagar/status_contas_pagar_module.dart';
import 'package:flutter_modular/flutter_modular.dart';

class FinanceiroModule extends Module {
  @override
  List<Module> get imports => [CoreModule()];

  @override
  void exportedBinds(i) {
    i.add<BancoRepository>(BancoRepositoryAPI.new);
    i.add<ContaBancariaRepository>(ContaBancariaRepositoryAPI.new);
    i.add<CentroCustoRepository>(CentroCustoRepositoryAPI.new);
    i.add<PlanoContasRepository>(PlanoContasRepositoryAPI.new);
    i.add<CategoriaCaixinhaRepository>(CategoriaCaixinhaRepositoryAPI.new);
    i.add<StatusContasPagarRepository>(StatusContasPagarRepositoryAPI.new);
  }

  @override
  void routes(r) {
    r.module(BancoRoutes.main, module: BancoModule());
    r.module(ContaBancariaRoutes.main, module: ContaBancariaModule());
    r.module(CentroCustoRoutes.main, module: CentroCustoModule());
    r.module(PlanoContasRoutes.main, module: PlanoContasModule());
    r.module(CategoriaCaixinhaRoutes.main, module: CategoriaCaixinhaModule());
    r.module(CaixinhaRoutes.main, module: CaixinhaModule());
    r.module(StatusContasPagarRoutes.main, module: StatusContasPagarModule());
  }
}
