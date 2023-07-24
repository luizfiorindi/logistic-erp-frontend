import 'package:flutter/material.dart';
import 'package:flutter_modular/flutter_modular.dart';

import '../auth/domain/routes/auth_routes.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({this.user, super.key});

  final String? user;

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
                      user ?? 'Usuário',
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.onPrimary,
                      ),
                    ),
                  ],
                ),
                TextButton(
                  onPressed: () => Modular.to
                      .navigate('${AuthRoute.main}${AuthRoute.logout}'),
                  style: TextButton.styleFrom(
                    foregroundColor: Theme.of(context).colorScheme.onPrimary,
                  ),
                  child: Text(user != null ? 'Sair' : 'Logar'),
                ),
              ],
            ),
          ),
          const ExpansionTile(
            title: Text(
              'TI',
              style: TextStyle(
                fontWeight: FontWeight.w600,
              ),
            ),
            leading: Icon(Icons.computer),
            children: [
              ExpansionTile(
                title: Text('Cadastro de Usuário'),
                children: [
                  ListTile(
                    title: Text('Novo'),
                    trailing: Icon(Icons.keyboard_arrow_right),
                  ),
                ],
              )
            ],
          ),
          const ExpansionTile(
            title: Text(
              'Financeiro',
              style: TextStyle(
                fontWeight: FontWeight.w600,
              ),
            ),
            leading: Icon(Icons.monetization_on_outlined),
            children: [
              ListTile(
                title: Text('Contas a Pagar'),
                trailing: Icon(Icons.keyboard_arrow_right),
              ),
              ListTile(
                title: Text('Contas a Receber'),
                trailing: Icon(Icons.keyboard_arrow_right),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
