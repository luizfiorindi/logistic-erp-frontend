import 'package:autlog_erp_front/app/auth/data/models/auth_user.dart';
import 'package:autlog_erp_front/app/components/custom_drawer.dart';
import 'package:autlog_erp_front/app/financeiro/bancos/domain/routes/banco_routes.dart';
import 'package:autlog_erp_front/app/financeiro/caixinha/domain/routes/caixinha_routes.dart';
import 'package:autlog_erp_front/app/financeiro/categoria_caixinha/domain/routes/categoria_caixinha_routes.dart';
import 'package:autlog_erp_front/app/financeiro/centro_custo/domain/routes/centro_custo_routes.dart';
import 'package:autlog_erp_front/app/financeiro/conta_bancaria/domain/routes/conta_bancaria_routes.dart';
import 'package:autlog_erp_front/app/financeiro/plano_contas/domain/routes/plano_contas_routes.dart';
import 'package:autlog_erp_front/app/financeiro/routes/financeiro_routes.dart';
import 'package:autlog_erp_front/app/financeiro/status_contas_pagar/domain/routes/status_contas_pagar_routes.dart';
import 'package:flutter/material.dart';

enum FinanceiroMenus {
  caixinha,
  contasPagar,
}

class FinanceiroMenu extends StatelessWidget {
  FinanceiroMenu(
      {required this.user,
      super.key,
      required this.controller,
      required this.callback});

  final AuthUser user;
  final ExpansionTileController controller;
  final Function callback;

  //Routes
  final mainRoute = FinanceiroRoutes.main;
  final bancoMainRoute = BancoRoutes.main;
  final bancosRoute = BancoRoutes.bancos;
  final contaBancariaMainRoute = ContaBancariaRoutes.main;
  final contaBancariaRoute = ContaBancariaRoutes.contaBancaria;
  final centroCustoMainRoute = CentroCustoRoutes.main;
  final centroCustoRoute = CentroCustoRoutes.centroCusto;
  final planoContasMainRoute = PlanoContasRoutes.main;
  final planoContasRoute = PlanoContasRoutes.planoContas;
  final categoriaCaixinhaMainRoute = CategoriaCaixinhaRoutes.main;
  final categoriaCaixinhaRoute = CategoriaCaixinhaRoutes.categoriaCaixinha;
  final caixinhaMainRoute = CaixinhaRoutes.main;
  final caixinhaConsultaRoute = CaixinhaRoutes.consultaCaixinha;
  final caixinhaLancamentoRoute = CaixinhaRoutes.lancamentoCaixinha;
  final statusContasPagarMainRoute = StatusContasPagarRoutes.main;
  final statusContasPagarRoute = StatusContasPagarRoutes.statusContasPagar;

  //Expansion controllers
  final caixinhaController = ExpansionTileController();
  final contasPagarController = ExpansionTileController();

  void _setCollapsedMenu(FinanceiroMenus currentMenu) {
    switch (currentMenu) {
      case FinanceiroMenus.caixinha:
        contasPagarController.collapse();
        break;
      case FinanceiroMenus.contasPagar:
        caixinhaController.collapse();
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return !user.acessos!.menuFinanceiro
        ? Container()
        : ExpansionTile(
            controller: controller,
            onExpansionChanged: (value) =>
                value ? callback(ExpansionMenu.financeiro) : null,
            title: const Text(
              'Financeiro',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            leading: const Icon(Icons.attach_money),
            children: [
              ListTile(
                title: const Text('Bancos'),
                trailing: const Icon(Icons.keyboard_arrow_right),
                onTap: () => Navigator.of(context)
                    .popAndPushNamed('$mainRoute$bancoMainRoute$bancosRoute'),
              ),
              ListTile(
                title: const Text('Contas Bancárias'),
                trailing: const Icon(Icons.keyboard_arrow_right),
                onTap: () => Navigator.of(context).popAndPushNamed(
                    '$mainRoute$contaBancariaMainRoute$contaBancariaRoute'),
              ),
              ListTile(
                title: const Text('Centro de Custo'),
                trailing: const Icon(Icons.keyboard_arrow_right),
                onTap: () => Navigator.of(context).popAndPushNamed(
                    '$mainRoute$centroCustoMainRoute$centroCustoRoute'),
              ),
              ListTile(
                title: const Text('Plano de Contas'),
                trailing: const Icon(Icons.keyboard_arrow_right),
                onTap: () => Navigator.of(context).popAndPushNamed(
                    '$mainRoute$planoContasMainRoute$planoContasRoute'),
              ),
              ExpansionTile(
                title: const Text('Caixinha'),
                controller: caixinhaController,
                onExpansionChanged: (value) =>
                    value ? _setCollapsedMenu(FinanceiroMenus.caixinha) : null,
                children: [
                  ListTile(
                    title: const Text('Categoria Caixinha'),
                    trailing: const Icon(Icons.keyboard_arrow_right),
                    onTap: () => Navigator.of(context).popAndPushNamed(
                        '$mainRoute$categoriaCaixinhaMainRoute$categoriaCaixinhaRoute'),
                  ),
                  ListTile(
                    title: const Text('Consulta Caixinha'),
                    trailing: const Icon(Icons.keyboard_arrow_right),
                    onTap: () => Navigator.of(context).popAndPushNamed(
                        '$mainRoute$caixinhaMainRoute$caixinhaConsultaRoute'),
                  ),
                  ListTile(
                    title: const Text('Lançamento Caixinha'),
                    trailing: const Icon(Icons.keyboard_arrow_right),
                    onTap: () => Navigator.of(context).popAndPushNamed(
                        '$mainRoute$caixinhaMainRoute$caixinhaLancamentoRoute'),
                  ),
                ],
              ),
              ExpansionTile(
                title: const Text('Contas a Pagar'),
                controller: contasPagarController,
                onExpansionChanged: (value) => value
                    ? _setCollapsedMenu(FinanceiroMenus.contasPagar)
                    : null,
                children: [
                  ListTile(
                    title: const Text('Status Contas a Pagar'),
                    trailing: const Icon(Icons.keyboard_arrow_right),
                    onTap: () => Navigator.of(context).popAndPushNamed(
                        '$mainRoute$statusContasPagarMainRoute$statusContasPagarRoute'),
                  ),
                ],
              ),
            ],
          );
  }
}
