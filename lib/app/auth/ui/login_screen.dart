import 'package:asp/asp.dart';
import 'package:autlog_erp_front/app/auth/domain/atoms/auth_atoms.dart';
import 'package:autlog_erp_front/app/auth/domain/atoms/login_atoms.dart';
import 'package:autlog_erp_front/app/auth/domain/entities/login.dart';
import 'package:autlog_erp_front/app/auth/domain/routes/auth_routes.dart';
import 'package:autlog_erp_front/app/auth/domain/states/login_state.dart';
import 'package:autlog_erp_front/app/components/custom_appbar_title.dart';
import 'package:autlog_erp_front/app/components/custom_snack_bar.dart';
import 'package:autlog_erp_front/app/components/custom_text_form_field.dart';
import 'package:autlog_erp_front/app/home/domain/routes/home_routes.dart';
import 'package:flutter/material.dart';
import 'package:autlog_erp_front/app/components/custom_text_form_field_password.dart';
import 'package:flutter_modular/flutter_modular.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final login = Login.empty();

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
                      validator: (_) => login.idUsuario.validator(),
                      labelText: 'Usuário',
                      prefixIcon: const Icon(Icons.person),
                      onChanged: (value) => login.setIdUsuario(value),
                      isDense: true,
                    ),
                    const SizedBox(height: 10),
                    Column(
                      children: [
                        CustomTextFormFieldPassword(
                          validator: (_) => login.senha.validator(),
                          labelText: 'Senha',
                          tooltip: 'Mostrar Senha',
                          onChanged: (value) => login.setSenha(value),
                          isDense: true,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            TextButton(
                              onPressed: () => Modular.to.pushNamed(
                                  '${AuthRoute.main}${AuthRoute.alteraSenha}'),
                              child: const Text('Alterar Senha'),
                            ),
                            TextButton(
                              onPressed: () => Modular.to.pushNamed(
                                  '${AuthRoute.main}${AuthRoute.recuperaSenha}'),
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
                      child: RxCallback(
                          effects: [
                            rxObserver(
                              () => loginState.value,
                              effect: (value) {
                                if (value is LoginFailure) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    customSnackBarError(context, value.message),
                                  );
                                }
                                if (value is LoginSuccess) {
                                  setUser.setValue(value.authUser);
                                  Modular.to.navigate(
                                      '${HomeRoute.main}${HomeRoute.home}');
                                }
                              },
                            ),
                          ],
                          child: RxBuilder(
                            builder: (_) {
                              final state = loginState.value;
                              return ElevatedButton(
                                onPressed: state is LoginLoading
                                    ? null
                                    : () {
                                        if (!_formKey.currentState!
                                            .validate()) {
                                          return;
                                        }
                                        setLogin.setValue(login);
                                      },
                                child: state is LoginLoading
                                    ? const SizedBox(
                                        height: 20,
                                        width: 20,
                                        child: CircularProgressIndicator(),
                                      )
                                    : const Text('Logar'),
                              );
                            },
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
