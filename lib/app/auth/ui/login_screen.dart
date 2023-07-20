import 'package:autlog_erp_front/app/auth/domain/stores/login_store.dart';
import 'package:autlog_erp_front/app/auth/domain/states/login_state.dart';
import 'package:autlog_erp_front/app/components/custom_appbar_title.dart';
import 'package:autlog_erp_front/app/components/custom_text_form_field.dart';
import 'package:autlog_erp_front/app/home/domain/routes/home_routes.dart';
import 'package:flutter/material.dart';

import 'package:autlog_erp_front/app/components/custom_text_form_field_password.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_modular/flutter_modular.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController userController = TextEditingController();
  TextEditingController passController = TextEditingController();

  final _formKey = GlobalKey<FormState>();
  final loginStore = Modular.get<LoginStore>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const CustomAppBarTitle(title: 'Login'),
      ),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/004.jpg'),
            fit: BoxFit.cover,
          ),
        ),
        alignment: Alignment.center,
        child: Container(
          alignment: Alignment.center,
          width: 280,
          child: Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            elevation: 8,
            child: Form(
              key: _formKey,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CustomTextFormField(
                      validator: (text) => loginStore.validaUsuario(text),
                      labelText: 'Usuário',
                      prefixIcon: const Icon(Icons.person),
                      controller: userController,
                      isDense: true,
                    ),
                    const SizedBox(height: 10),
                    Column(
                      children: [
                        CustomTextFormFieldPassword(
                          validator: (text) => loginStore.validaSenha(text),
                          labelText: 'Senha',
                          tooltip: 'Mostrar Senha',
                          controller: passController,
                          isDense: true,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            TextButton(
                              onPressed: () {},
                              child: const Text('Alterar Senha'),
                            ),
                            TextButton(
                              onPressed: () {},
                              child: const Text('Esqueceu a Senha?'),
                            ),
                          ],
                        ),
                      ],
                    ),
                    Container(
                      width: 240,
                      height: 40,
                      margin: const EdgeInsets.only(top: 20),
                      child: BlocListener<LoginStore, LoginState>(
                          bloc: loginStore,
                          listener: (context, state) {
                            if (state is LoginFailure) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  backgroundColor:
                                      Theme.of(context).colorScheme.error,
                                  behavior: SnackBarBehavior.floating,
                                  width: MediaQuery.sizeOf(context).width * 0.5,
                                  content: Container(
                                    alignment: Alignment.center,
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 30),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(Icons.error_outline,
                                            color: Theme.of(context)
                                                .colorScheme
                                                .onPrimary),
                                        const SizedBox(
                                          width: 5,
                                        ),
                                        Expanded(
                                          child: Text(
                                            state.message,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            }
                            if (state is LoginSuccess) {
                              Modular.to.navigate(
                                  '${HomeRoute.main}${HomeRoute.home}');
                            }
                          },
                          child: BlocBuilder<LoginStore, LoginState>(
                            bloc: loginStore,
                            builder: (_, state) => ElevatedButton(
                              onPressed: state is LoginLoading
                                  ? null
                                  : () {
                                      if (!_formKey.currentState!.validate()) {
                                        return;
                                      }
                                      loginStore.setLogin(userController.text,
                                          passController.text);
                                      _formKey.currentState!.reset();
                                    },
                              child: state is LoginLoading
                                  ? const SizedBox(
                                      height: 20,
                                      width: 20,
                                      child: CircularProgressIndicator(),
                                    )
                                  : const Text('Logar'),
                            ),
                          )),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
