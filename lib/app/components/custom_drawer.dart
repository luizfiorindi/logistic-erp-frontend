import 'package:autlog_erp_front/app/auth/data/models/auth_user.dart';
import 'package:autlog_erp_front/app/financeiro/ui/financeiro_menu.dart';
import 'package:autlog_erp_front/app/ti/ui/ti_menu.dart';
import 'package:flutter/material.dart';

import '../auth/domain/routes/auth_routes.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({required this.user, super.key});

  final AuthUser user;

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
          FinanceiroMenu(user: user),
          TIMenu(user: user),
        ],
      ),
    );
  }
}
