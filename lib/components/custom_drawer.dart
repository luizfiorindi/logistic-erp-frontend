import 'package:flutter/material.dart';
import 'package:flutter_modular/flutter_modular.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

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
                const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.person,
                      color: Colors.white,
                      size: 18,
                    ),
                    SizedBox(width: 5),
                    Text(
                      'JOAOZINHO.SILVA',
                      style: TextStyle(
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
                TextButton(
                  onPressed: () => Modular.to.navigate('auth/login'),
                  style: TextButton.styleFrom(
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('Sair'),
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
