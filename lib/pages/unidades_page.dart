import 'package:flutter/material.dart';
import '../repository/mock_data.dart';
import '../widgets/card_tile.dart';

class UnidadesPage extends StatelessWidget {
  const UnidadesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Unidades')),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: mockUnidades.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 2.8,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12),
        itemBuilder: (_, i) {
          final u = mockUnidades[i];
          return CardTile(
            title: 'Apartamento ${u['apto']}',
            subtitle:
                'Responsável: ${u['responsavel']} • ${u['status']} • ${u['moradores']} moradores',
            trailing:
                TextButton(onPressed: () {}, child: const Text('Ver Detalhe')),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
          onPressed: () {}, label: const Text('Nova Unidade')),
    );
  }
}
