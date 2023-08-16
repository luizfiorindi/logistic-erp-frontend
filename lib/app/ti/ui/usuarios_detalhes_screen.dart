import 'dart:js_interop';

import 'package:autlog_erp_front/app/components/custom_appbar_title.dart';
import 'package:autlog_erp_front/app/components/custom_checkbox_listtile.dart';
import 'package:autlog_erp_front/app/components/custom_snack_bar.dart';
import 'package:autlog_erp_front/app/components/custom_text_form_field.dart';
import 'package:autlog_erp_front/app/components/custom_text_form_field_password.dart';
import 'package:autlog_erp_front/app/components/upper_case_input_formatter.dart';
import 'package:autlog_erp_front/app/ti/domain/entities/usuario.dart';
import 'package:autlog_erp_front/app/ti/domain/events/usuario_events.dart';
import 'package:autlog_erp_front/app/ti/domain/routes/ti_routes.dart';
import 'package:autlog_erp_front/app/ti/domain/routes/usuario_routes.dart';
import 'package:autlog_erp_front/app/ti/domain/states/usuario_states.dart';
import 'package:autlog_erp_front/app/ti/domain/stores/usuario_store.dart';
import 'package:autlog_erp_front/app/ti/ui/shimmer_usuario_detalhes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_modular/flutter_modular.dart';
import 'package:shimmer/shimmer.dart';

class UsuarioDetalhesScreen extends StatefulWidget {
  const UsuarioDetalhesScreen({this.usuario, super.key});

  final Usuario? usuario;

  @override
  State<UsuarioDetalhesScreen> createState() => _UsuarioDetalhesScreenState();
}

class _UsuarioDetalhesScreenState extends State<UsuarioDetalhesScreen> {
  final usuarioStore = Modular.get<UsuarioStore>();
  final _formKey = GlobalKey<FormState>();
  bool novoUsuario = true;
  late Usuario usuario;

  @override
  void initState() {
    if (widget.usuario == null) {
      usuario = Usuario.empty();
    } else {
      novoUsuario = false;
      usuario = widget.usuario!;
    }
    super.initState();
  }

  Future<void> _excluirUsuario() async {
    return showDialog<void>(
        context: context,
        barrierDismissible: false,
        builder: (context) {
          return AlertDialog(
            title: const Text('Excluir usuário!'),
            content: const Text('Confirmar a exclusão do usuário?'),
            actions: [
              TextButton(
                  onPressed: () => Modular.to.pop(),
                  child: const Text('Cancelar')),
              TextButton(
                  onPressed: () {
                    Modular.to.pop();
                    usuarioStore.add(UsuarioExcluir(usuario));
                  },
                  child: const Text('Confirmar')),
            ],
          );
        });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const CustomAppBarTitle(title: 'Detalhes Usuário'),
        actions: [
          IconButton(
            onPressed: () => Modular.to.popAndPushNamed(
                '${TiRoutes.main}${UsuarioRoutes.main}${UsuarioRoutes.usuarioDetalhes}'),
            icon: const Icon(Icons.add),
            tooltip: 'Novo usuário',
          ),
        ],
      ),
      body: Align(
        alignment: Alignment.topCenter,
        child: SizedBox(
          width: 400,
          child: BlocListener<UsuarioStore, UsuarioStates>(
            bloc: usuarioStore,
            listener: (context, state) {
              if (state is UsuarioSuccess) {
                novoUsuario = false;
                usuarioStore.add(UsuarioConsultar(usuario.id.toString()));
                Future.delayed(const Duration(seconds: 2)).then((value) =>
                    ScaffoldMessenger.of(context).showSnackBar(
                        customSnackBarSuccess(context, state.message)));
              }
              if (state is UsuarioError) {
                ScaffoldMessenger.of(context)
                    .showSnackBar(customSnackBarError(context, state.message));
              }
              if (state is UsuarioExcluirSuccess) {
                ScaffoldMessenger.of(context).showSnackBar(
                    customSnackBarSuccess(context, state.message));
                Modular.to.pop();
                usuarioStore
                    .add(UsuarioConsultarVarios(ativos: true, inativos: false));
              }
            },
            child: BlocBuilder<UsuarioStore, UsuarioStates>(
              bloc: usuarioStore,
              builder: (_, state) {
                if (state is UsuarioLoading) {
                  return Shimmer.fromColors(
                    baseColor: Colors.grey,
                    highlightColor: Colors.white,
                    child: const ShimmerUsuarioDetalhes(),
                  );
                } else {
                  return Form(
                    key: _formKey,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    child: ListView(
                      padding: const EdgeInsets.only(top: 15),
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: CustomCheckboxListTile(
                                title: 'Ativo',
                                value: usuario.ativo,
                                onChanged: (value) {
                                  setState(
                                      () => usuario.setativo(value ?? false));
                                },
                              ),
                            ),
                            IconButton(
                                onPressed: novoUsuario
                                    ? null
                                    : () => _excluirUsuario(),
                                icon: const Icon(
                                  Icons.delete,
                                  color: Colors.grey,
                                ),
                                tooltip: 'Excluir usuário'),
                          ],
                        ),
                        CustomTextFormField(
                          labelText: 'ID',
                          isDense: true,
                          inputFormatters: [UpperCaseInputFormatter()],
                          initialValue: usuario.id.toString(),
                          readOnly: !novoUsuario,
                          onChanged: (value) => usuario.setID(value),
                          validator: (_) => usuario.id.validator(),
                        ),
                        const SizedBox(height: 12),
                        CustomTextFormField(
                          labelText: 'Nome',
                          isDense: true,
                          initialValue: usuario.nome.toString(),
                          onChanged: (value) => usuario.setNome(value),
                          validator: (text) => usuario.nome.validator(),
                        ),
                        const SizedBox(height: 12),
                        CustomTextFormField(
                          labelText: 'E-mail',
                          isDense: true,
                          initialValue: usuario.email.toString(),
                          onChanged: (value) => usuario.setEmail(value),
                          validator: (_) => usuario.email.validator(),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: CustomTextFormFieldPassword(
                                labelText: 'Senha',
                                onChanged: (value) => usuario.setSenha(value),
                                validator: (_) => usuario.validarSenha(),
                              ),
                            ),
                            const SizedBox(width: 5),
                            SizedBox(
                              height: 43,
                              child: ElevatedButton(
                                  onPressed: novoUsuario
                                      ? null
                                      : () {
                                          if (usuario.senha.validator() ==
                                              null) {
                                            usuarioStore.add(
                                                UsuarioAlterarSenha(
                                                    idUsuario:
                                                        usuario.id.toString(),
                                                    novaSenha: usuario.senha
                                                        .toString()));
                                          } else {
                                            ScaffoldMessenger.of(context)
                                                .showSnackBar(
                                                    customSnackBarError(context,
                                                        'Senha inválida'));
                                          }
                                        },
                                  child: const Text('Alterar senha')),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        CustomCheckboxListTile(
                          title: 'Altera senha no próximo login?',
                          value: usuario.alteraSenha,
                          onChanged: (value) {
                            setState(
                                () => usuario.setalteraSenha(value ?? false));
                          },
                        ),
                        const SizedBox(height: 12),
                        CustomCheckboxListTile(
                          title: 'Separador',
                          value: usuario.separador,
                          onChanged: (value) {
                            setState(
                                () => usuario.setseparador(value ?? false));
                          },
                        ),
                        const SizedBox(height: 12),
                        CustomCheckboxListTile(
                          title: 'Conferente',
                          value: usuario.conferente,
                          onChanged: (value) {
                            setState(
                                () => usuario.setconferente(value ?? false));
                          },
                        ),
                        const SizedBox(height: 12),
                        DropdownButtonFormField(
                          isDense: true,
                          items: const [
                            DropdownMenuItem(
                              child: Text('Ponto Padrão'),
                            )
                          ],
                          onChanged: (value) {},
                        ),
                        const SizedBox(height: 12),
                        usuario.dataAlteraSenha.isNull
                            ? const Text('')
                            : Text(
                                'Data altera senha: ${usuario.dataAlteraSenha}'),
                        const SizedBox(height: 12),
                        SizedBox(
                          height: 43,
                          child: ElevatedButton(
                            child: const Text('Salvar'),
                            onPressed: () {
                              if (_formKey.currentState!.validate()) {
                                if (novoUsuario) {
                                  usuarioStore.add(UsuarioSalvar(usuario));
                                } else {
                                  usuarioStore.add(UsuarioAlterar(usuario));
                                }
                              }
                            },
                          ),
                        ),
                      ],
                    ),
                  );
                }
              },
            ),
          ),
        ),
      ),
    );
  }
}
