import 'package:flutter/material.dart';

class ShimmerNotificacaoUsuario extends StatelessWidget {
  const ShimmerNotificacaoUsuario({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 5,
      itemBuilder: (context, index) => ListTile(
        title: Container(
          height: 6,
          decoration: BoxDecoration(
            color: Colors.grey,
            shape: BoxShape.rectangle,
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        subtitle: Column(
          children: [
            const SizedBox(height: 3),
            Container(
              height: 3,
              decoration: BoxDecoration(
                color: Colors.grey,
                shape: BoxShape.rectangle,
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            const SizedBox(height: 3),
            Container(
              height: 3,
              decoration: BoxDecoration(
                color: Colors.grey,
                shape: BoxShape.rectangle,
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            const SizedBox(height: 3),
            Container(
              height: 3,
              decoration: BoxDecoration(
                color: Colors.grey,
                shape: BoxShape.rectangle,
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
