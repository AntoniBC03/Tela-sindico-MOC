import 'package:flutter/material.dart';
import '../widgets/card_tile.dart';

class LiberacaoLoginPage extends StatelessWidget {
  const LiberacaoLoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final reqs = const [
      {'nome': 'Pedro Silva', 'apto': 'Apt 401', 'status': 'Pendente'},
      {'nome': 'Julia Costa', 'apto': 'Apt 205', 'status': 'Aprovada'},
      {'nome': 'Roberto Santos', 'apto': 'Apt 108', 'status': 'Negada'},
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('Liberação de Login')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: reqs
            .map((r) => CardTile(
                  title: r['nome']!,
                  subtitle: '${r['apto']} • ${r['status']}',
                  trailing: Wrap(spacing: 8, children: [
                    TextButton(onPressed: () {}, child: const Text('Aprovar')),
                    TextButton(onPressed: () {}, child: const Text('Negar')),
                  ]),
                ))
            .toList(),
      ),
    );
  }
}
