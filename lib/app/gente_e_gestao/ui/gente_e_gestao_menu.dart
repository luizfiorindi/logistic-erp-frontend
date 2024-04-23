import 'package:autlog_erp_front/app/auth/data/models/auth_user.dart';
import 'package:autlog_erp_front/app/components/custom_drawer.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/colaborador/domain/routes/colaborador_routes.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/genero/domain/routes/genero_routes.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/routes/gente_e_gestao_routes.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/status_colaborador/domain/routes/status_colaborador_routes.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_conta/domain/routes/tipo_conta_routes.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_contrato/domain/routes/tipo_contrato_routes.dart';
import 'package:autlog_erp_front/app/gente_e_gestao/tipo_salario/domain/routes/tipo_salario_routes.dart';
import 'package:flutter/material.dart';

class GenteEGestaoMenu extends StatelessWidget {
  const GenteEGestaoMenu({
    super.key,
    required this.user,
    required this.controller,
    required this.callback,
  });

  final AuthUser user;
  final ExpansionTileController controller;
  final Function callback;

  final genteEGestaoRoute = GenteEGestaoRoutes.main;
  final generoMainRoute = GeneroRoutes.main;
  final generoRoute = GeneroRoutes.genero;
  final tipoContaMainRoute = TipoContaRoutes.main;
  final tipoContaRoute = TipoContaRoutes.tipoConta;
  final statusColaboradorMainRoute = StatusColaboradorRoutes.main;
  final statusColaboradorRoute = StatusColaboradorRoutes.statusColaborador;
  final tipoSalarioMainRoute = TipoSalarioRoutes.main;
  final tipoSalarioRoute = TipoSalarioRoutes.tipoSalario;
  final tipoContratoMainRoute = TipoContratoRoutes.main;
  final tipoContratoRoute = TipoContratoRoutes.tipoContrato;
  final colaboradorMainRoute = ColaboradorRoutes.main;
  final colaboradorRoute = ColaboradorRoutes.colaborador;

  @override
  Widget build(BuildContext context) {
    return !user.acessos!.menuRh
        ? Container()
        : ExpansionTile(
            controller: controller,
            onExpansionChanged: (value) =>
                value ? callback(ExpansionMenu.genteEGestao) : null,
            leading: const Icon(Icons.groups),
            title: const Text(
              'Gente & Gestão',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            children: [
              ExpansionTile(title: const Text('Cadastros'), children: [
                ListTile(
                  title: const Text('Colaborador'),
                  trailing: const Icon(Icons.keyboard_arrow_right),
                  onTap: () => Navigator.of(context).popAndPushNamed(
                      '$genteEGestaoRoute$colaboradorMainRoute$colaboradorRoute'),
                ),
                ListTile(
                  title: const Text('Gênero'),
                  trailing: const Icon(Icons.keyboard_arrow_right),
                  onTap: () => Navigator.of(context).popAndPushNamed(
                      '$genteEGestaoRoute$generoMainRoute$generoRoute'),
                ),
                ListTile(
                  title: const Text('Status'),
                  trailing: const Icon(Icons.keyboard_arrow_right),
                  onTap: () => Navigator.of(context).popAndPushNamed(
                      '$genteEGestaoRoute$statusColaboradorMainRoute$statusColaboradorRoute'),
                ),
                ListTile(
                  title: const Text('Tipo de Conta'),
                  trailing: const Icon(Icons.keyboard_arrow_right),
                  onTap: () => Navigator.of(context).popAndPushNamed(
                      '$genteEGestaoRoute$tipoContaMainRoute$tipoContaRoute'),
                ),
                ListTile(
                  title: const Text('Tipo de Contrato'),
                  trailing: const Icon(Icons.keyboard_arrow_right),
                  onTap: () => Navigator.of(context).popAndPushNamed(
                      '$genteEGestaoRoute$tipoContratoMainRoute$tipoContratoRoute'),
                ),
                ListTile(
                  title: const Text('Tipo de Salário'),
                  trailing: const Icon(Icons.keyboard_arrow_right),
                  onTap: () => Navigator.of(context).popAndPushNamed(
                      '$genteEGestaoRoute$tipoSalarioMainRoute$tipoSalarioRoute'),
                ),
              ]),
            ],
          );
  }
}
