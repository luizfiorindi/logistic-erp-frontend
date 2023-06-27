import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool passVisible = false;
  String? userError;
  String? passError;
  bool isLogged = false;
  TextEditingController userController = TextEditingController();
  TextEditingController passController = TextEditingController();

  void _togglePassVisible() {
    setState(() {
      passVisible = !passVisible;
    });
  }

  void _validaLogin() {
    setState(() {
      userError = userController.text.isEmpty ? 'Usuário obrigatório' : null;
      passError = passController.text.isEmpty ? 'Senha obrigatória' : null;
      if (userController.text != 'joaozinho.silva' ||
          passController.text != '1234') {
        isLogged = false;
      } else {
        isLogged = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Login'),
        centerTitle: true,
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
          width: 270,
          height: 250,
          decoration: const BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(10)),
            color: Colors.white,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Padding(
                padding: const EdgeInsets.all(9.0),
                child: TextField(
                  controller: userController,
                  decoration: InputDecoration(
                    labelText: 'Usuário',
                    errorText: userError,
                    errorMaxLines: 1,
                    border: const OutlineInputBorder(),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(9.0),
                child: TextField(
                  obscureText: !passVisible,
                  controller: passController,
                  decoration: InputDecoration(
                    border: const OutlineInputBorder(),
                    labelText: 'Senha',
                    errorText: passError,
                    suffixIcon: IconButton(
                      onPressed: _togglePassVisible,
                      icon: Icon(passVisible
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined),
                      tooltip: 'Mostrar senha',
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(9.0),
                child: SizedBox(
                  width: 254,
                  height: 40,
                  child: ElevatedButton(
                    onPressed: () {
                      _validaLogin();
                      if (isLogged) {
                        Navigator.popAndPushNamed(context, '/');
                      } else if (userError == null && passError == null) {
                        showDialog(
                            context: context,
                            builder: (context) {
                              return AlertDialog(
                                title: const Text('Login inválido!'),
                                content:
                                    const Text('Usuário e ou senha inválidos!'),
                                actions: [
                                  TextButton(
                                      onPressed: () {
                                        Navigator.pop(context);
                                      },
                                      child: const Text('Fechar')),
                                ],
                              );
                            });
                      }
                    },
                    child: const Text('Logar'),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
