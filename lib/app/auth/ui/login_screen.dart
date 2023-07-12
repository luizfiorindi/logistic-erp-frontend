import 'package:autlog_erp_front/app/auth/domain/login_controller.dart';
import 'package:autlog_erp_front/app/auth/domain/login_state.dart';
import 'package:autlog_erp_front/app/components/custom_appbar_title.dart';
import 'package:autlog_erp_front/app/components/custom_text_form_field.dart';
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
  final loginController = Modular.get<LoginController>();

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
          width: 275,
          height: 265,
          decoration: const BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(10)),
            color: Colors.white,
          ),
          child: Form(
            key: _formKey,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  CustomTextFormField(
                    validator: (text) => loginController.validaUsuario(text),
                    labelText: 'Usuário',
                    prefixIcon: const Icon(Icons.person),
                    controller: userController,
                  ),
                  Column(
                    children: [
                      CustomTextFormFieldPassword(
                        validator: (text) => loginController.validaSenha(text),
                        labelText: 'Senha',
                        tooltip: 'Mostrar Senha',
                        controller: passController,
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
                  SizedBox(
                    width: 259,
                    height: 40,
                    child: BlocBuilder<LoginController, LoginState>(
                      bloc: loginController,
                      builder: (_, state) => ElevatedButton(
                        onPressed: state is LoginLoading
                            ? null
                            : () {
                                if (!_formKey.currentState!.validate()) return;
                                loginController.setLogin(
                                    userController.text, passController.text);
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
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
