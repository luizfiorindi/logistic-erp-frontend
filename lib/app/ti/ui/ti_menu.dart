import 'package:autlog_erp_front/app/auth/data/models/auth_user.dart';
import 'package:autlog_erp_front/app/ti/domain/routes/ti_routes.dart';
import 'package:autlog_erp_front/app/ti/domain/routes/usuario_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_modular/flutter_modular.dart';

class TIMenu extends StatelessWidget {
  const TIMenu({required this.user, super.key});

  final AuthUser user;

  final mainRoute = TiRoutes.main;
  final usMRoute = UsuarioRoutes.main;
  final us = UsuarioRoutes.usuarios;

  @override
  Widget build(BuildContext context) {
    return !user.acessos!.menuTi
        ? Container()
        : ExpansionTile(
            title: const Text(
              'TI',
              style: TextStyle(
                fontWeight: FontWeight.w600,
              ),
            ),
            leading: const Icon(Icons.computer),
            children: [
              ListTile(
                title: const Text('Usuários'),
                trailing: const Icon(Icons.keyboard_arrow_right),
                onTap: () => Modular.to.navigate('$mainRoute$usMRoute$us'),
              ),
            ],
          );
  }
}
