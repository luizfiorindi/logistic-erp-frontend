import 'package:autlog_erp_front/app/auth/domain/routes/auth_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_modular/flutter_modular.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2)).then(
        (value) => Modular.to.navigate('${AuthRoute.main}${AuthRoute.login}'));
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Theme.of(context).primaryColor,
      child: const Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image(
            image: AssetImage('assets/images/logo-branco.png'),
            height: 200,
            width: 195,
          ),
          SizedBox(
            height: 50,
          ),
          SizedBox(width: 400, child: LinearProgressIndicator()),
        ],
      ),
    );
  }
}
