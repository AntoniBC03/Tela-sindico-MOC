import 'package:flutter/material.dart';
import '../repository/mock_data.dart';
import '../widgets/card_tile.dart';

class EncomendasPage extends StatelessWidget {
  const EncomendasPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Encomendas')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: mockEncomendas
            .map((e) => CardTile(
                  title: '${e.apto} • ${e.morador}',
                  subtitle: 'Registro: ${e.hora} • ${e.status}',
                  trailing: TextButton(
                      onPressed: () {}, child: const Text('Registrar Entrega')),
                ))
            .toList(),
      ),
    );
  }
}
