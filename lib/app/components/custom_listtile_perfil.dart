import 'package:flutter/material.dart';

class CustomListTilePerfil extends StatelessWidget {
  const CustomListTilePerfil({
    required this.title,
    required this.status,
    this.onTap,
    super.key,
  });

  final String title;
  final bool status;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(title),
      trailing: status
          ? const Text('Ativo',
              style:
                  TextStyle(color: Colors.green, fontWeight: FontWeight.bold))
          : const Text('Inativo',
              style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
      shape: const RoundedRectangleBorder(
        side: BorderSide(width: 0.2),
        borderRadius: BorderRadius.all(Radius.circular(2)),
      ),
      onTap: onTap,
    );
  }
}
