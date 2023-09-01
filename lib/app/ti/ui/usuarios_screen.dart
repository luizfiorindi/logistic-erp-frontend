import 'package:asp/asp.dart';
import 'package:autlog_erp_front/app/components/custom_appbar_title.dart';
import 'package:autlog_erp_front/app/components/custom_checkbox_listtile.dart';
import 'package:autlog_erp_front/app/components/custom_listtile_user.dart';
import 'package:autlog_erp_front/app/components/custom_snack_bar.dart';
import 'package:autlog_erp_front/app/components/custom_text_form_field.dart';
import 'package:autlog_erp_front/app/ti/domain/atoms/usuario_atoms.dart';
import 'package:autlog_erp_front/app/ti/domain/routes/ti_routes.dart';
import 'package:autlog_erp_front/app/ti/domain/routes/usuario_routes.dart';
import 'package:autlog_erp_front/app/ti/domain/states/usuario_states.dart';
import 'package:flutter/material.dart';

class UsuariosScreen extends StatefulWidget {
  const UsuariosScreen({super.key});

  @override
  State<UsuariosScreen> createState() => _UsuariosScreenState();
}

class _UsuariosScreenState extends State<UsuariosScreen> {
  @override
  Widget build(BuildContext context) {
    context.select(
        () => [usuarioAtivosState, usuarioInativosState, usuarioTextState]);
    return Scaffold(
      appBar: AppBar(
        title: const CustomAppBarTitle(title: 'Usuários'),
        actions: [
          IconButton(
            onPressed: () => Navigator.of(context).pushNamed(
                '${TiRoutes.main}${UsuarioRoutes.main}${UsuarioRoutes.usuarioDetalhes}'),
            icon: const Icon(Icons.add),
            tooltip: 'Novo usuário',
          ),
        ],
      ),
      body: Align(
        alignment: Alignment.topCenter,
        child: SizedBox(
          width: 600,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                height: 100,
                child: Card(
                  margin: const EdgeInsets.symmetric(vertical: 15),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Row(
                      children: [
                        Expanded(
                          child: CustomCheckboxListTile(
                            value: usuarioAtivosState.value,
                            onChanged: (value) =>
                                usuarioAtivosState.setValue(value ?? true),
                            title: 'Ativos',
                          ),
                        ),
                        Expanded(
                          child: CustomCheckboxListTile(
                            value: usuarioInativosState.value,
                            onChanged: (value) =>
                                usuarioInativosState.setValue(value ?? false),
                            title: 'Inativos',
                          ),
                        ),
                        Expanded(
                          child: CustomTextFormField(
                            key: Key(usuarioKey.value.toString()),
                            initialValue: usuarioTextState.value,
                            isDense: true,
                            labelText: 'Nome ou ID',
                            onChanged: (value) =>
                                usuarioTextState.setValue(value),
                          ),
                        ),
                        IconButton(
                          onPressed: () => usuarioConsultarVarios.setValue((
                            ativos: usuarioAtivosState.value,
                            inativos: usuarioInativosState.value,
                            text: usuarioTextState.value
                          )),
                          icon: const Icon(Icons.search),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              RxCallback(
                effects: [
                  rxObserver(() => usuarioState.value, effect: (value) {
                    if (value is UsuarioError) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        customSnackBarError(context, value.message),
                      );
                    }
                  }),
                ],
                child: RxBuilder(
                  builder: (_) {
                    final state = usuarioState.value;
                    if (state is UsuarioConsultarVariosSuccess) {
                      return Expanded(
                        child: ListView(
                            children: state.usuarios
                                .map((e) => Padding(
                                      padding:
                                          const EdgeInsets.only(bottom: 10),
                                      child: CustomListTileUser(
                                        title: e.id.toString(),
                                        subtitle: e.nome.toString(),
                                        status: e.ativo,
                                        onTap: () => Navigator.of(context)
                                            .pushNamed(
                                                '${TiRoutes.main}${UsuarioRoutes.main}${UsuarioRoutes.usuarioDetalhes}',
                                                arguments: e),
                                      ),
                                    ))
                                .toList()),
                      );
                    }
                    if (state is UsuarioConsultarSuccess) {
                      return Expanded(
                          child: ListView(
                        children: [
                          CustomListTileUser(
                            title: state.usuario.id.toString(),
                            subtitle: state.usuario.nome.toString(),
                            status: state.usuario.ativo,
                            onTap: () => Navigator.of(context).pushNamed(
                                '${TiRoutes.main}${UsuarioRoutes.main}${UsuarioRoutes.usuarioDetalhes}',
                                arguments: state.usuario),
                          )
                        ],
                      ));
                    }
                    if (state is UsuarioLoading) {
                      return const Center(
                        child: LinearProgressIndicator(),
                      );
                    }
                    return Container();
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
