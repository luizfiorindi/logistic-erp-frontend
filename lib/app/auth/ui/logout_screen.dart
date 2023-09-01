import 'package:autlog_erp_front/app/auth/domain/atoms/auth_atoms.dart';
import 'package:autlog_erp_front/app/auth/domain/routes/auth_routes.dart';
import 'package:flutter/material.dart';

class LogOutScreen extends StatefulWidget {
  const LogOutScreen({super.key});

  @override
  State<LogOutScreen> createState() => _LogOutScreenState();
}

class _LogOutScreenState extends State<LogOutScreen> {
  @override
  void initState() {
    super.initState();

    Future(() => setLogout());
    Future.delayed(const Duration(seconds: 1))
        .then((value) => Navigator.of(context).pushNamedAndRemoveUntil(
              '${AuthRoute.main}${AuthRoute.login}',
              (route) => false,
            ));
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
