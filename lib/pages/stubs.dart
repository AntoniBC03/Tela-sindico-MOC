import 'package:flutter/material.dart';

class SimpleStubPage extends StatelessWidget {
  final String title;
  const SimpleStubPage(this.title, {super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(children: [
      Text(title, style: Theme.of(context).textTheme.headlineMedium),
      const SizedBox(height: 8),
      const Text(
          'Tela em construção. Envie o print desta tela para eu replicar o layout fiel.'),
    ]);
  }
}
