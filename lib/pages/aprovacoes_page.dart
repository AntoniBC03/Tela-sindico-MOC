import 'package:flutter/material.dart';
import '../repository/mock_data.dart';
import '../widgets/card_tile.dart';

class AprovacoesPage extends StatelessWidget {
  const AprovacoesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Aprovação e Histórico')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: mockAprovacoes
            .map((a) => CardTile(
                  title: a['titulo'],
                  subtitle:
                      'Autor: ${a['autor']} • ${a['status']} • ${a['criadoEm']}',
                  trailing: TextButton(
                      onPressed: () {}, child: const Text('Ver Detalhe')),
                ))
            .toList(),
      ),
    );
  }
}
