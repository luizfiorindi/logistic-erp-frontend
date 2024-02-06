import 'package:autlog_erp_front/app/auth/data/models/auth_user.dart';
import 'package:autlog_erp_front/app/components/custom_drawer.dart';
import 'package:autlog_erp_front/app/ti/domain/routes/perfil_acessos_routes.dart';
import 'package:autlog_erp_front/app/ti/domain/routes/ti_routes.dart';
import 'package:autlog_erp_front/app/ti/domain/routes/usuario_routes.dart';
import 'package:flutter/material.dart';

class TIMenu extends StatelessWidget {
  const TIMenu(
      {required this.user,
      super.key,
      required this.controller,
      required this.callback});

  final AuthUser user;
  final ExpansionTileController controller;
  final Function callback;

  final mainRoute = TiRoutes.main;
  final usMRoute = UsuarioRoutes.main;
  final us = UsuarioRoutes.usuarios;
  final paMRoute = PerfilAcessosRoutes.main;
  final perfilAcessos = PerfilAcessosRoutes.perfis;

  @override
  Widget build(BuildContext context) {
    return !user.acessos!.menuTi
        ? Container()
        : ExpansionTile(
            controller: controller,
            onExpansionChanged: (value) =>
                value ? callback(ExpansionMenu.ti) : null,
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
                onTap: () => Navigator.of(context)
                    .popAndPushNamed('$mainRoute$usMRoute$us'),
              ),
              ListTile(
                title: const Text('Perfil Acessos'),
                trailing: const Icon(Icons.keyboard_arrow_right),
                onTap: () => Navigator.of(context)
                    .popAndPushNamed('$mainRoute$paMRoute$perfilAcessos'),
              ),
            ],
          );
  }
}
