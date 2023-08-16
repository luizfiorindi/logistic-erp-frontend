import 'package:autlog_erp_front/app/components/custom_appbar_title.dart';
import 'package:autlog_erp_front/app/components/custom_checkbox_listtile.dart';
import 'package:autlog_erp_front/app/components/custom_listtile_user.dart';
import 'package:autlog_erp_front/app/components/custom_snack_bar.dart';
import 'package:autlog_erp_front/app/components/custom_text_form_field.dart';
import 'package:autlog_erp_front/app/ti/domain/events/usuario_events.dart';
import 'package:autlog_erp_front/app/ti/domain/routes/ti_routes.dart';
import 'package:autlog_erp_front/app/ti/domain/routes/usuario_routes.dart';
import 'package:autlog_erp_front/app/ti/domain/states/usuario_states.dart';
import 'package:autlog_erp_front/app/ti/domain/stores/usuario_store.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_modular/flutter_modular.dart';

class UsuariosScreen extends StatefulWidget {
  const UsuariosScreen({super.key});

  @override
  State<UsuariosScreen> createState() => _UsuariosScreenState();
}

class _UsuariosScreenState extends State<UsuariosScreen> {
  final usuarioStore = Modular.get<UsuarioStore>();
  bool ativos = true;
  bool inativos = false;
  String? text;

  void toogleAtivos(bool? value) => setState(() {
        ativos = value ?? false;
      });

  void toogleInativos(bool? value) => setState(() {
        inativos = value ?? false;
      });

  void setText(String? value) => text = value;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const CustomAppBarTitle(title: 'Usuários'),
        actions: [
          IconButton(
            onPressed: () => Modular.to.pushNamed(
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
                            value: ativos,
                            onChanged: (value) => toogleAtivos(value),
                            title: 'Ativos',
                          ),
                        ),
                        Expanded(
                          child: CustomCheckboxListTile(
                            value: inativos,
                            onChanged: (value) => toogleInativos(value),
                            title: 'Inativos',
                          ),
                        ),
                        Expanded(
                          child: CustomTextFormField(
                            isDense: true,
                            labelText: 'Nome ou ID',
                            onChanged: (value) => setText(value),
                          ),
                        ),
                        IconButton(
                          onPressed: () => usuarioStore.add(
                            UsuarioConsultarVarios(
                              ativos: ativos,
                              inativos: inativos,
                              text: text,
                            ),
                          ),
                          icon: const Icon(Icons.search),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              BlocListener<UsuarioStore, UsuarioStates>(
                bloc: usuarioStore,
                listener: (context, state) {
                  if (state is UsuarioError) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      customSnackBarError(context, state.message),
                    );
                  }
                },
                child: BlocBuilder<UsuarioStore, UsuarioStates>(
                  bloc: usuarioStore,
                  builder: (_, state) {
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
                                        onTap: () => Modular.to.pushNamed(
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
                            onTap: () => Modular.to.pushNamed(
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
