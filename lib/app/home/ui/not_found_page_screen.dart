import 'package:autlog_erp_front/app/home/domain/routes/home_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_modular/flutter_modular.dart';

class NotFoundPageScreen extends StatelessWidget {
  const NotFoundPageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        alignment: Alignment.center,
        color: Theme.of(context).primaryColor,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              '404',
              style: TextStyle(
                color: Colors.white,
                fontSize: 150,
              ),
            ),
            const Text(
              'Página não encontrada',
              style: TextStyle(
                fontSize: 45,
                color: Colors.white,
              ),
            ),
            IconButton(
              onPressed: () =>
                  Modular.to.navigate('${HomeRoute.main}${HomeRoute.home}'),
              icon: const Icon(Icons.home),
              color: Colors.white,
              iconSize: 45,
              tooltip: 'Voltar para Home',
            )
          ],
        ),
      ),
    );
  }
}
