import 'package:asp/asp.dart';
import 'package:autlog_erp_front/app/components/custom_appbar_title.dart';
import 'package:autlog_erp_front/app/components/custom_checkbox_listtile.dart';
import 'package:autlog_erp_front/app/components/custom_snack_bar.dart';
import 'package:autlog_erp_front/app/components/custom_text_form_field.dart';
import 'package:autlog_erp_front/app/components/custom_text_form_field_password.dart';
import 'package:autlog_erp_front/app/components/upper_case_input_formatter.dart';
import 'package:autlog_erp_front/app/ti/domain/atoms/usuario_atoms.dart';
import 'package:autlog_erp_front/app/ti/domain/entities/usuario.dart';
import 'package:autlog_erp_front/app/ti/domain/routes/notificacao_usuario_routes.dart';
import 'package:autlog_erp_front/app/ti/domain/routes/perfil_usuario_routes.dart';
import 'package:autlog_erp_front/app/ti/domain/routes/ti_routes.dart';
import 'package:autlog_erp_front/app/ti/domain/routes/usuario_routes.dart';
import 'package:autlog_erp_front/app/ti/domain/states/usuario_states.dart';
import 'package:autlog_erp_front/app/ti/ui/shimmer_usuario_detalhes.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class UsuarioDetalhesScreen extends StatefulWidget {
  const UsuarioDetalhesScreen({this.usuario, super.key});

  final Usuario? usuario;

  @override
  State<UsuarioDetalhesScreen> createState() => _UsuarioDetalhesScreenState();
}

class _UsuarioDetalhesScreenState extends State<UsuarioDetalhesScreen> {
  final _formKey = GlobalKey<FormState>();
  bool novoUsuario = true;
  late Usuario usuario;

  @override
  void initState() {
    super.initState();
    if (widget.usuario == null) {
      usuario = Usuario.empty();
    } else {
      novoUsuario = false;
      usuario = widget.usuario!;
    }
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
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Cancelar')),
              TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                    usuarioExcluir.setValue(usuario);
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
            onPressed: () => Navigator.of(context).popAndPushNamed(
                '${TiRoutes.main}${UsuarioRoutes.main}${UsuarioRoutes.usuarioDetalhes}'),
            icon: const Icon(Icons.add),
            tooltip: 'Novo usuário',
          ),
          IconButton(
            onPressed: () => Navigator.of(context).pushNamed(
                '${TiRoutes.main}${PerfilUsuarioRoutes.main}${PerfilUsuarioRoutes.perfilUsuario}${usuario.id}'),
            icon: const Icon(Icons.key_rounded),
            tooltip: 'Perfil',
          ),
          IconButton(
            onPressed: () => Navigator.of(context).pushNamed(
                '${TiRoutes.main}${NotificacaoUsuarioRoutes.main}${NotificacaoUsuarioRoutes.notificacaoUsuario}${usuario.id}'),
            icon: const Icon(Icons.notifications),
            tooltip: 'Notificações',
          ),
        ],
      ),
      body: Align(
        alignment: Alignment.topCenter,
        child: SizedBox(
          width: 400,
          child: RxCallback(
            effects: [
              rxObserver(
                () => usuarioDetalhesState.value,
                effect: (value) {
                  if (value is UsuarioSuccess) {
                    novoUsuario = false;
                    usuarioConsultar.setValue(usuario.id.toString());
                    ScaffoldMessenger.of(context).showSnackBar(
                        customSnackBarSuccess(context, value.message));
                  }
                  if (value is UsuarioError) {
                    ScaffoldMessenger.of(context).showSnackBar(
                        customSnackBarError(context, value.message));
                  }
                  if (value is UsuarioExcluirSuccess) {
                    usuarioConsultarVarios
                        .setValue((ativos: true, inativos: false, text: null));
                    ScaffoldMessenger.of(context).showSnackBar(
                        customSnackBarSuccess(context, value.message));
                    Navigator.of(context).pop();
                  }
                },
              ),
            ],
            child: RxBuilder(
              builder: (_) {
                final state = usuarioDetalhesState.value;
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
                                            usuarioAlterarSenha.setValue(
                                              (
                                                idUsuario:
                                                    usuario.id.toString(),
                                                novaSenha:
                                                    usuario.senha.toString()
                                              ),
                                            );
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
                        usuario.dataAlteraSenha == null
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
                                  usuarioSalvar.setValue(usuario);
                                } else {
                                  usuarioAlterar.setValue(usuario);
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
