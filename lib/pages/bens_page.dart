import 'package:flutter/material.dart';
import '../repository/mock_data.dart';
import '../widgets/card_tile.dart';

class BensPage extends StatelessWidget {
  const BensPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Bens Patrimoniais')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: mockBens
            .map((b) => CardTile(
                  title: b['nome'],
                  subtitle:
                      'Estado: ${b['estado']} • Patrimônio: ${b['patrimonio']}',
                  trailing:
                      TextButton(onPressed: () {}, child: const Text('Editar')),
                ))
            .toList(),
      ),
    );
  }
}
