import 'package:flutter/material.dart';
import '../repository/mock_data.dart';
import '../widgets/card_tile.dart';

class AvisosHistoricoPage extends StatelessWidget {
  const AvisosHistoricoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Histórico de Comunicados')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: mockAvisos
            .map((a) => CardTile(
                  title: a['titulo'],
                  subtitle:
                      'Publicação: ${a['publicadoEm']} • Visualizações: ${a['visualizacoes']}',
                  trailing: TextButton(
                      onPressed: () {}, child: const Text('Visualizar')),
                ))
            .toList(),
      ),
    );
  }
}
