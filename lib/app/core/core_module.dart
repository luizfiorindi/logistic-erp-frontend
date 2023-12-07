import 'package:autlog_erp_front/app/auth/data/auth_repository.dart';
import 'package:autlog_erp_front/app/auth/data/auth_repository_api.dart';
import 'package:autlog_erp_front/app/auth/domain/reducers/auth_reducer.dart';
import 'package:autlog_erp_front/app/financeiro/bancos/data/banco_repository.dart';
import 'package:autlog_erp_front/app/financeiro/bancos/data/banco_repository_api.dart';
import 'package:autlog_erp_front/app/financeiro/centro_custo/data/centro_custo_repository.dart';
import 'package:autlog_erp_front/app/financeiro/centro_custo/data/centro_custo_repository_api.dart';
import 'package:autlog_erp_front/app/financeiro/conta_bancaria/data/conta_bancaria_repository.dart';
import 'package:autlog_erp_front/app/financeiro/conta_bancaria/data/conta_bancaria_repository_api.dart';
import 'package:autlog_erp_front/app/services/dio_http_service.dart';
import 'package:autlog_erp_front/app/services/http_service.dart';
import 'package:autlog_erp_front/app/ti/data/perfil_acessos_repository.dart';
import 'package:autlog_erp_front/app/ti/data/perfil_acessos_repository_api.dart';
import 'package:flutter_modular/flutter_modular.dart';

class CoreModule extends Module {
  @override
  void exportedBinds(i) {
    i.addSingleton<HttpService>(DioHttpService.new);
    i.add<AuthRepository>(AuthRepositoryAPI.new);
    i.addSingleton(AuthReducer.new);
    i.add<PerfilAcessosRepository>(PerfilAcessosRepositoryAPI.new);
    i.add<BancoRepository>(BancoRepositoryAPI.new);
    i.add<ContaBancariaRepository>(ContaBancariaRepositoryAPI.new);
    i.add<CentroCustoRepository>(CentroCustoRepositoryAPI.new);
  }
}
