import 'package:flutter/material.dart';
import '../repository/mock_data.dart';
import '../widgets/card_tile.dart';

class AssembleiasPage extends StatelessWidget {
  const AssembleiasPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Assembleias')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: mockAssembleias
            .map((e) => CardTile(
                  title: e['titulo'],
                  subtitle:
                      'Data: ${e['data']} • Inscritos: ${e['inscritos']} • ${e['status']}',
                  trailing: Wrap(spacing: 8, children: [
                    TextButton(
                        onPressed: () {}, child: const Text('Visualizar')),
                    TextButton(onPressed: () {}, child: const Text('Editar')),
                  ]),
                ))
            .toList(),
      ),
    );
  }
}
