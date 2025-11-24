import 'package:flutter/material.dart';
import '../repository/mock_data.dart';
import '../widgets/card_tile.dart';

class VisitantesPage extends StatelessWidget {
  const VisitantesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Visitantes')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: mockVisitantes
            .map((v) => CardTile(
                  title: v.nome,
                  subtitle: '${v.apartamento} • Entrada: ${v.entrada}'
                      '${v.saida != null ? ' • Saída: ${v.saida}' : ''}',
                  trailing: TextButton(
                      onPressed: () {}, child: const Text('Registrar Saída')),
                ))
            .toList(),
      ),
      floatingActionButton: FloatingActionButton.extended(
          onPressed: () {}, label: const Text('Registrar Entrada')),
    );
  }
}
