import 'package:autlog_erp_front/app/core/core_module.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/colaborador/colaborador_module.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/colaborador/data/colaborador_repository.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/colaborador/data/colaborador_repository_api.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/colaborador/domain/routes/colaborador_routes.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/genero/data/genero_repository.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/genero/data/genero_repository_api.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/genero/domain/routes/genero_routes.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/genero/genero_module.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/status_colaborador/data/status_colaborador_repository.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/status_colaborador/data/status_colaborador_repository_api.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/status_colaborador/domain/routes/status_colaborador_routes.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/status_colaborador/status_colaborador_module.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_conta/data/tipo_conta_repository.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_conta/data/tipo_conta_repository_api.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_conta/domain/routes/tipo_conta_routes.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_conta/tipo_conta_module.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_contrato/data/tipo_contrato_repository.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_contrato/data/tipo_contrato_repository_api.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_contrato/domain/routes/tipo_contrato_routes.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_contrato/tipo_contrato_mudule.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_salario/data/tipo_salario_repository.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_salario/data/tipo_salario_repository_api.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_salario/domain/routes/tipo_salario_routes.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_salario/tipo_salario_module.dart';
import 'package:flutter_modular/flutter_modular.dart';

class GenteEGestaoModule extends Module {
  @override
  List<Module> get imports => [CoreModule()];

  @override
  void exportedBinds(i) {
    i.add<GeneroRepository>(GeneroRepositoryAPI.new);
    i.add<TipoContaRepository>(TipoContaRepositoryAPI.new);
    i.add<StatusColaboradorRepository>(StatusColaboradorRepositoryAPI.new);
    i.add<TipoSalarioRepository>(TipoSalarioRepositoryAPI.new);
    i.add<TipoContratoRepository>(TipoContratoRepositoryAPI.new);
    i.add<ColaboradorRepository>(ColaboradorRepositoryAPI.new);
  }

  @override
  void routes(r) {
    r.module(GeneroRoutes.main, module: GeneroModule());
    r.module(TipoContaRoutes.main, module: TipoContaModule());
    r.module(StatusColaboradorRoutes.main, module: StatusColaboradorModule());
    r.module(TipoSalarioRoutes.main, module: TipoSalarioModule());
    r.module(TipoContratoRoutes.main, module: TipoContratoModule());
    r.module(ColaboradorRoutes.main, module: ColaboradorModule());
  }
}
