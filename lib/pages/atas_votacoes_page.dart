import 'package:flutter/material.dart';
import '../repository/mock_data.dart';
import '../widgets/card_tile.dart';

class AtasVotacoesPage extends StatelessWidget {
  const AtasVotacoesPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Reaproveita documentos como atas publicadas
    return Scaffold(
      appBar: AppBar(title: const Text('Atas e Votações')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: mockDocs
            .map((d) => CardTile(
                  title: d.nome,
                  subtitle: 'Tamanho: ${d.tamanho} • Upload: ${d.dataUpload}',
                  trailing: TextButton(
                      onPressed: () {}, child: const Text('Baixar PDF')),
                ))
            .toList(),
      ),
    );
  }
}
