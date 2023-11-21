import 'package:autlog_erp_front/app/financeiro/bancos/banco_module.dart';
import 'package:autlog_erp_front/app/financeiro/bancos/domain/routes/banco_routes.dart';
import 'package:flutter_modular/flutter_modular.dart';

class FinanceiroModule extends Module {
  @override
  void routes(r) {
    r.module(BancoRoutes.main, module: BancoModule());
  }
}
