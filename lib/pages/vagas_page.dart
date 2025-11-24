import 'package:flutter/material.dart';
import '../repository/mock_data.dart';
import '../widgets/card_tile.dart';

class VagasPage extends StatelessWidget {
  const VagasPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Vagas')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: mockVagas.length,
        itemBuilder: (_, i) {
          final v = mockVagas[i];
          return CardTile(
            title: 'Vaga ${v.codigo}',
            subtitle: '${v.apto} • Bloco ${v.bloco} • ${v.status}',
            trailing: TextButton(onPressed: () {}, child: const Text('Editar')),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
          onPressed: () {}, label: const Text('Nova Vaga')),
    );
  }
}
