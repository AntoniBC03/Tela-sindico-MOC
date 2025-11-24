import 'package:flutter/material.dart';
import '../widgets/card_tile.dart';

class ChavesPage extends StatelessWidget {
  const ChavesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final lista = const [
      {'item': 'Salão de festas', 'status': 'Emprestada'},
      {'item': 'Quadra', 'status': 'Disponível'},
      {'item': 'Churrasqueira 1', 'status': 'Emprestada'},
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('Chaves')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: lista
            .map((e) => CardTile(
                  title: e['item']!,
                  subtitle: 'Status: ${e['status']}',
                  trailing: TextButton(
                      onPressed: () {},
                      child: const Text('Registrar Devolução')),
                ))
            .toList(),
      ),
    );
  }
}
