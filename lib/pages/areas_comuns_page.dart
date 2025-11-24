import 'package:flutter/material.dart';
import '../repository/mock_data.dart';
import '../widgets/card_tile.dart';

class AreasComunsPage extends StatelessWidget {
  const AreasComunsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Áreas Comuns')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: mockAreas.length,
        itemBuilder: (_, i) {
          final a = mockAreas[i];
          return CardTile(
            title: a['nome'],
            subtitle: 'Capacidade: ${a['capacidade']} • Status: ${a['status']}',
            trailing: TextButton(onPressed: () {}, child: const Text('Editar')),
          );
        },
      ),
    );
  }
}
