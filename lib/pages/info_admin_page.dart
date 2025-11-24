import 'package:flutter/material.dart';
import '../repository/mock_data.dart';
import '../widgets/card_tile.dart';

class InfoAdminPage extends StatelessWidget {
  const InfoAdminPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Informações Administrativas')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('Gestão Administrativa', style: TextStyle(fontSize: 18)),
          const SizedBox(height: 8),
          ...mockDiretiva.map((m) => CardTile(
                title: m['nome'],
                subtitle: 'Cargo: ${m['cargo']} • Contato: ${m['contato']}',
              )),
          const SizedBox(height: 16),
          const Text('Informações Financeiras', style: TextStyle(fontSize: 18)),
          const SizedBox(height: 8),
          const CardTile(
              title: 'Conta corrente: Banco do Brasil • Agência 000-9'),
        ],
      ),
    );
  }
}
