import 'package:autlog_erp_front/app/core/core_module.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/genero/data/genero_repository.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/genero/data/genero_repository_api.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/genero/domain/routes/genero_routes.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/genero/genero_module.dart';
import 'package:flutter_modular/flutter_modular.dart';

class GenteEGestaoModule extends Module {
  @override
  List<Module> get imports => [CoreModule()];

  @override
  void exportedBinds(i) {
    i.add<GeneroRepository>(GeneroRepositoryAPI.new);
  }

  @override
  void routes(r) {
    r.module(GeneroRoutes.main, module: GeneroModule());
  }
}
