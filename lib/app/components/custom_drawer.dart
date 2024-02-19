import 'package:autlog_erp_front/app/auth/data/models/auth_user.dart';
import 'package:autlog_erp_front/app/auth/domain/routes/auth_routes.dart';
import 'package:autlog_erp_front/app/financeiro/ui/financeiro_menu.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/ui/gente_e_gestao_menu.dart';
import 'package:autlog_erp_front/app/ti/ui/ti_menu.dart';
import 'package:flutter/material.dart';

enum ExpansionMenu {
  financeiro,
  ti,
  genteEGestao,
}

class CustomDrawer extends StatelessWidget {
  CustomDrawer({required this.user, super.key});

  final AuthUser user;
  final financeiroController = ExpansionTileController();
  final tiController = ExpansionTileController();
  final genteEGestaoController = ExpansionTileController();

  void setCollapsedMenu(ExpansionMenu currentMenu) {
    switch (currentMenu) {
      case ExpansionMenu.financeiro:
        tiController.collapse();
        genteEGestaoController.collapse();
        break;
      case ExpansionMenu.ti:
        genteEGestaoController.collapse();
        financeiroController.collapse();
        break;
      case ExpansionMenu.genteEGestao:
        tiController.collapse();
        financeiroController.collapse();
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              color: Theme.of(context).primaryColor,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                const Image(
                  image: AssetImage('assets/images/logo-branco.png'),
                  width: 30,
                  height: 34,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.person,
                      color: Theme.of(context).colorScheme.onPrimary,
                      size: 18,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      user.usuario,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.onPrimary,
                      ),
                    ),
                  ],
                ),
                TextButton(
                  onPressed: () => Navigator.of(context)
                      .popAndPushNamed('${AuthRoute.main}${AuthRoute.logout}'),
                  style: TextButton.styleFrom(
                    foregroundColor: Theme.of(context).colorScheme.onPrimary,
                  ),
                  child: const Text('Sair'),
                ),
              ],
            ),
          ),
          FinanceiroMenu(
            user: user,
            controller: financeiroController,
            callback: setCollapsedMenu,
          ),
          GenteEGestaoMenu(
            user: user,
            controller: genteEGestaoController,
            callback: setCollapsedMenu,
          ),
          TIMenu(
            user: user,
            controller: tiController,
            callback: setCollapsedMenu,
          ),
        ],
      ),
    );
  }
}
