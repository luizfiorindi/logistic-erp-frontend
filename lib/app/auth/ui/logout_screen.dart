import 'package:autlog_erp_front/app/auth/domain/routes/auth_routes.dart';
import 'package:autlog_erp_front/app/auth/domain/stores/auth_store.dart';
import 'package:flutter/material.dart';
import 'package:flutter_modular/flutter_modular.dart';

class LogOutScreen extends StatefulWidget {
  const LogOutScreen({super.key});

  @override
  State<LogOutScreen> createState() => _LogOutScreenState();
}

class _LogOutScreenState extends State<LogOutScreen> {
  @override
  void initState() {
    super.initState();
    final authStore = Modular.get<AuthStore>();
    authStore.setLogout();
    Future.delayed(const Duration(seconds: 1)).then(
        (value) => Modular.to.navigate('${AuthRoute.main}${AuthRoute.login}'));
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Theme.of(context).primaryColor,
      child: Center(
        child: CircularProgressIndicator(
            color: Theme.of(context).colorScheme.onPrimary),
      ),
    );
  }
}
