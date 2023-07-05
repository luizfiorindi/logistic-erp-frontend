import 'package:flutter/material.dart';

class CustomAppBarTitle extends StatelessWidget {
  const CustomAppBarTitle({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Image(
          image: AssetImage('assets/images/logo-branco.png'),
          height: 34,
          width: 30,
          fit: BoxFit.contain,
        ),
        const SizedBox(width: 5),
        Text(title),
      ],
    );
  }
}
