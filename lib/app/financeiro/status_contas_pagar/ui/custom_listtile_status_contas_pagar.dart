import 'package:flutter/material.dart';

class CustomListTileStatusContasPagar extends StatelessWidget {
  const CustomListTileStatusContasPagar({
    required this.title,
    required this.subtitle,
    required this.status,
    this.onTap,
    this.onDelete,
    super.key,
  });

  final String title;
  final String subtitle;
  final bool status;
  final VoidCallback? onTap;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: IconButton(
        onPressed: onDelete,
        icon: Icon(
          Icons.delete,
          color: Colors.red[700],
        ),
        tooltip: 'Excluir',
      ),
      leading: status
          ? const Icon(Icons.check_circle_outline, color: Colors.green)
          : Icon(Icons.block, color: Colors.red[700]),
      shape: const RoundedRectangleBorder(
        side: BorderSide(width: 0.2),
        borderRadius: BorderRadius.all(Radius.circular(2)),
      ),
      onTap: onTap,
    );
  }
}
