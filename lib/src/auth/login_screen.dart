import 'package:autlog_erp_front/src/components/custom_appbar_title.dart';
import 'package:autlog_erp_front/src/components/custom_text_form_field.dart';
import 'package:flutter/material.dart';

import 'package:autlog_erp_front/src/components/custom_text_form_field_password.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool isLogged = false;
  TextEditingController userController = TextEditingController();
  TextEditingController passController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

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
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Usuário obrigatório';
                      }
                      return null;
                    },
                    controller: userController,
                    labelText: 'Usuário',
                    prefixIcon: const Icon(Icons.person),
                  ),
                  Column(
                    children: [
                      CustomTextFormFieldPassword(
                        labelText: 'Senha',
                        tooltip: 'Mostrar Senha',
                        passController: passController,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Senha obrigatória';
                          }
                          return null;
                        },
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
                    child: ElevatedButton(
                      onPressed: () {},
                      child: const Text('Logar'),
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
