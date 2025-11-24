import 'package:flutter/material.dart';
import '../repository/mock_data.dart';
import '../widgets/card_tile.dart';

class TerceirizadosPage extends StatelessWidget {
  const TerceirizadosPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Terceirizados')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: mockTerceirizados
            .map((t) => CardTile(
                  title: t['nome']!,
                  subtitle: '${t['funcao']} • Turno: ${t['turno']}',
                  trailing: TextButton(
                      onPressed: () {}, child: const Text('Ver Perfil')),
                ))
            .toList(),
      ),
      floatingActionButton: FloatingActionButton.extended(
          onPressed: () {}, label: const Text('Novo Terceirizado')),
    );
  }
}
