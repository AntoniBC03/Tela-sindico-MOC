import 'package:flutter/material.dart';
import '../repository/mock_data.dart';
import '../widgets/card_tile.dart';

class ChamadosPage extends StatelessWidget {
  const ChamadosPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Solicitações e Chamados')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: mockChamados
            .map((c) => CardTile(
                  title: c['titulo'],
                  subtitle: '${c['apto']} • ${c['status']} • ${c['data']}',
                  trailing: TextButton(
                      onPressed: () {}, child: const Text('Atender')),
                ))
            .toList(),
      ),
    );
  }
}
