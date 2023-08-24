import 'package:asp/asp.dart';
import 'package:autlog_erp_front/app/auth/domain/atoms/auth_atoms.dart';
import 'package:autlog_erp_front/app/components/custom_appbar_title.dart';
import 'package:autlog_erp_front/app/components/custom_drawer.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final userStore = context.select(() => user.value);
    return Scaffold(
      appBar: AppBar(
        title: const CustomAppBarTitle(title: 'Home'),
      ),
      drawer:
          userStore != null ? CustomDrawer(user: userStore) : const Drawer(),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
              image: AssetImage('assets/images/fundo_home.png'),
              fit: BoxFit.cover),
        ),
      ),
    );
  }
}
