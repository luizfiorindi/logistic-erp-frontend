import 'package:flutter/material.dart';

class CustomListTileColaborador extends StatelessWidget {
  const CustomListTileColaborador({
    required this.title,
    required this.subtitle,
    this.onTap,
    super.key,
  });

  final String title;
  final String subtitle;

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(title),
      subtitle: Text(subtitle),
      shape: const RoundedRectangleBorder(
        side: BorderSide(width: 0.2),
        borderRadius: BorderRadius.all(Radius.circular(2)),
      ),
      onTap: onTap,
    );
  }
}
