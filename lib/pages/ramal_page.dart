import 'package:flutter/material.dart';
import '../repository/mock_data.dart';
import '../widgets/card_tile.dart';

class RamalPage extends StatelessWidget {
  const RamalPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ramais')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: mockRamais
            .map((r) => CardTile(
                  title: r['setor']!,
                  subtitle: 'Ramal: ${r['ramal']}',
                  trailing:
                      TextButton(onPressed: () {}, child: const Text('Editar')),
                ))
            .toList(),
      ),
      floatingActionButton: FloatingActionButton.extended(
          onPressed: () {}, label: const Text('Novo Ramal')),
    );
  }
}
