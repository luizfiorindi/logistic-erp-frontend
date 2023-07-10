import 'package:autlog_erp_front/src/components/custom_appbar_title.dart';
import 'package:autlog_erp_front/src/components/custom_drawer.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const CustomAppBarTitle(title: 'Home'),
      ),
      drawer: const CustomDrawer(),
    );
  }
}
