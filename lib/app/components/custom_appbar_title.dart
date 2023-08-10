import 'package:autlog_erp_front/app/home/domain/routes/home_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_modular/flutter_modular.dart';

class CustomAppBarTitle extends StatelessWidget {
  const CustomAppBarTitle({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        GestureDetector(
          onTap: () =>
              Modular.to.navigate('${HomeRoute.main}${HomeRoute.home}'),
          child: const Image(
            image: AssetImage('assets/images/logo-branco.png'),
            height: 34,
            width: 30,
            fit: BoxFit.contain,
          ),
        ),
        const SizedBox(width: 5),
        Text(title),
      ],
    );
  }
}
