import 'package:flutter/material.dart';
import '../repository/mock_data.dart';
import '../widgets/card_tile.dart';

class ConfigDiretivaPage extends StatelessWidget {
  const ConfigDiretivaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Configuração Diretiva')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: mockDiretiva
            .map((m) => CardTile(
                  title: m['nome'],
                  subtitle: 'Cargo: ${m['cargo']} • Contato: ${m['contato']}',
                  trailing: Wrap(spacing: 8, children: [
                    TextButton(onPressed: () {}, child: const Text('Editar')),
                    TextButton(onPressed: () {}, child: const Text('Remover')),
                  ]),
                ))
            .toList(),
      ),
      floatingActionButton: FloatingActionButton.extended(
          onPressed: () {}, label: const Text('Adicionar Membro')),
    );
  }
}
