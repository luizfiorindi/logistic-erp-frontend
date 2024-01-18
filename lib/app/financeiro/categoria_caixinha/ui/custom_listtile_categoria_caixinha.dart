import 'package:flutter/material.dart';

class CustomListTileCategoriaCaixinha extends StatelessWidget {
  const CustomListTileCategoriaCaixinha({
    required this.title,
    required this.subtitle,
    required this.status,
    this.onTap,
    super.key,
  });

  final String title;
  final String subtitle;
  final bool status;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: status
          ? const Text('Ativo', style: TextStyle(color: Colors.green))
          : const Text('Inativo', style: TextStyle(color: Colors.red)),
      shape: const RoundedRectangleBorder(
        side: BorderSide(width: 0.2),
        borderRadius: BorderRadius.all(Radius.circular(2)),
      ),
      onTap: onTap,
    );
  }
}
