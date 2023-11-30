import 'package:flutter/material.dart';

class CustomListTileContaBancaria extends StatelessWidget {
  const CustomListTileContaBancaria({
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
          ? const Icon(Icons.account_balance_wallet, color: Colors.green)
          : Icon(Icons.account_balance_wallet_outlined, color: Colors.red[700]),
      shape: const RoundedRectangleBorder(
        side: BorderSide(width: 0.2),
        borderRadius: BorderRadius.all(Radius.circular(2)),
      ),
      onTap: onTap,
    );
  }
}
