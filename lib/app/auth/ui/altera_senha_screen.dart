import 'package:autlog_erp_front/app/auth/domain/entities/altera_senha.dart';
import 'package:autlog_erp_front/app/auth/domain/routes/auth_routes.dart';
import 'package:autlog_erp_front/app/auth/domain/states/alterar_senha_state.dart';
import 'package:autlog_erp_front/app/auth/domain/stores/alterar_senha_store.dart';
import 'package:autlog_erp_front/app/components/custom_appbar_title.dart';
import 'package:autlog_erp_front/app/components/custom_snack_bar.dart';
import 'package:autlog_erp_front/app/components/custom_text_form_field.dart';
import 'package:autlog_erp_front/app/components/custom_text_form_field_password.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_modular/flutter_modular.dart';

import '../domain/events/alterar_senha_event.dart';

class AlteraSenhaScreen extends StatefulWidget {
  const AlteraSenhaScreen({super.key});

  @override
  State<AlteraSenhaScreen> createState() => _AlteraSenhaScreenState();
}

class _AlteraSenhaScreenState extends State<AlteraSenhaScreen> {
  final alteraSenha = AlteraSenha.empty();
  final alterarSenhaStore = Modular.get<AlterarSenhaStore>();
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const CustomAppBarTitle(title: 'Alterar Senha'),
      ),
      body: BlocListener<AlterarSenhaStore, AlterarSenhaState>(
        bloc: alterarSenhaStore,
        listener: (context, state) {
          if (state is AlterarSenhaFailure) {
            ScaffoldMessenger.of(context)
                .showSnackBar(customSnackBarError(context, state.message));
          }
          if (state is AlterarSenhaSuccess) {
            ScaffoldMessenger.of(context)
                .showSnackBar(customSnackBarSuccess(context, state.message));
            Modular.to.navigate('${AuthRoute.main}${AuthRoute.login}');
          }
        },
        child: Form(
            key: _formKey,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: Center(
              child: SizedBox(
                width: 280,
                height: 400,
                child: ListView(
                  children: [
                    CustomTextFormField(
                      labelText: 'Usuário',
                      prefixIcon: const Icon(Icons.person),
                      isDense: true,
                      onChanged: (value) => alteraSenha.setIdUsuario(value),
                      validator: (_) => alteraSenha.idUsuario.validator(),
                    ),
                    const SizedBox(height: 12),
                    CustomTextFormFieldPassword(
                      labelText: 'Senha',
                      isDense: true,
                      onChanged: (value) => alteraSenha.setSenha(value),
                      validator: (_) => alteraSenha.senha.validator(),
                    ),
                    const SizedBox(height: 12),
                    CustomTextFormFieldPassword(
                      labelText: 'Nova senha',
                      isDense: true,
                      onChanged: (value) => alteraSenha.setNovaSenha(value),
                      validator: (_) => alteraSenha.novaSenha.validator(),
                    ),
                    const SizedBox(height: 12),
                    CustomTextFormFieldPassword(
                      labelText: 'Redigite nova senha',
                      isDense: true,
                      onChanged: (value) => alteraSenha.setrdNovaSenha(value),
                      validator: (_) => alteraSenha.validaRedigiteNovaSenha(),
                    ),
                    const SizedBox(height: 12),
                    BlocBuilder<AlterarSenhaStore, AlterarSenhaState>(
                      bloc: alterarSenhaStore,
                      builder: (_, state) => SizedBox(
                        height: 43,
                        child: ElevatedButton(
                          onPressed: state is AlterarSenhaLoading
                              ? null
                              : () {
                                  if (_formKey.currentState!.validate()) {
                                    alterarSenhaStore
                                        .add(AlterarSenhaSubmit(alteraSenha));
                                  }
                                },
                          child: state is AlterarSenhaLoading
                              ? const CircularProgressIndicator()
                              : const Text('Confirmar'),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            )),
      ),
    );
  }
}
