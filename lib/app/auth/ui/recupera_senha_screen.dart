import 'package:asp/asp.dart';
import 'package:autlog_erp_front/app/auth/domain/atoms/recupera_senha_atoms.dart';
import 'package:autlog_erp_front/app/auth/domain/entities/recupera_senha.dart';
import 'package:autlog_erp_front/app/auth/domain/states/recupera_senha_state.dart';
import 'package:autlog_erp_front/app/components/custom_appbar_title.dart';
import 'package:autlog_erp_front/app/components/custom_snack_bar.dart';
import 'package:autlog_erp_front/app/components/custom_text_form_field.dart';
import 'package:autlog_erp_front/app/components/custom_text_form_field_password.dart';
import 'package:flutter/material.dart';

class RecuperaSenhaScreen extends StatelessWidget {
  RecuperaSenhaScreen({super.key});

  final recuperaSenha = RecuperaSenha.empty();
  final _formKey = GlobalKey<FormState>();

  void _solicitaToken(BuildContext context) {
    if (recuperaSenha.idUsuario.toString().isEmpty) {
      ScaffoldMessenger.of(context)
          .showSnackBar(customSnackBarError(context, 'Informe o usuário'));
    } else {
      rsSolicitaToken.setValue(recuperaSenha);
    }
  }

  @override
  Widget build(BuildContext context) {
    final rsState = context.select(() => recuperaSenhaState.value);
    return Scaffold(
      appBar: AppBar(
        title: const CustomAppBarTitle(title: 'Recuperar Senha'),
      ),
      body: RxCallback(
        effects: [
          rxObserver(
            () => recuperaSenhaState.value,
            effect: (value) {
              if (value is RsSolicitaTokenSuccess) {
                ScaffoldMessenger.of(context).showSnackBar(
                    customSnackBarSuccess(context, value.message));
              }
              if (value is RsSolicitaTokenFailure) {
                ScaffoldMessenger.of(context)
                    .showSnackBar(customSnackBarError(context, value.message));
              }
              if (value is RsAlteraSenhaTokenSuccess) {
                ScaffoldMessenger.of(context).showSnackBar(
                    customSnackBarSuccess(context, value.message));
                Navigator.of(context).maybePop();
              }
              if (value is RsAlteraSenhaTokenFailure) {
                ScaffoldMessenger.of(context)
                    .showSnackBar(customSnackBarError(context, value.message));
              }
            },
          )
        ],
        child: Form(
            key: _formKey,
            child: Center(
              child: SizedBox(
                width: 280,
                height: 550,
                child: ListView(
                  children: [
                    const Text(
                      'Informe seu usuário e clique em \n"Novo token" para receber um token por \ne-mail',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 12),
                    CustomTextFormField(
                      labelText: 'Usuário',
                      prefixIcon: const Icon(Icons.person),
                      onChanged: (value) => recuperaSenha.setIdUsuario(value),
                      validator: (_) => recuperaSenha.idUsuario.validator(),
                    ),
                    Align(
                      alignment: Alignment.topLeft,
                      child: TextButton(
                          onPressed: rsState is RsLoading
                              ? null
                              : () => _solicitaToken(context),
                          child: rsState is RsLoading
                              ? const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator())
                              : const Text('Novo token')),
                    ),
                    const SizedBox(
                      width: 10,
                    ),
                    const SizedBox(height: 12),
                    CustomTextFormField(
                      labelText: 'Token',
                      hintText: 'token recebido no e-mail',
                      prefixIcon: const Icon(Icons.vpn_key),
                      onChanged: (value) => recuperaSenha.setToken(value),
                      validator: (_) => recuperaSenha.validaToken(),
                    ),
                    const SizedBox(height: 12),
                    CustomTextFormFieldPassword(
                      labelText: 'Nova senha',
                      onChanged: (value) => recuperaSenha.setNovaSenha(value),
                      validator: (_) => recuperaSenha.novaSenha.validator(),
                    ),
                    const SizedBox(height: 12),
                    CustomTextFormFieldPassword(
                      labelText: 'Redigite nova senha',
                      onChanged: (value) => recuperaSenha.setrdNovaSenha(value),
                      validator: (_) => recuperaSenha.validaRedigiteNovaSenha(),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: 240,
                      height: 45,
                      child: ElevatedButton(
                          onPressed: rsState is RsLoading
                              ? null
                              : () {
                                  if (_formKey.currentState!.validate()) {
                                    rsAlteraSenhaToken.setValue(recuperaSenha);
                                  }
                                },
                          child: const Text('Alterar Senha')),
                    ),
                  ],
                ),
              ),
            )),
      ),
    );
  }
}
