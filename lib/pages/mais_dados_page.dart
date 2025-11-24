import 'package:flutter/material.dart';
import '../widgets/card_tile.dart';

class MaisDadosPage extends StatelessWidget {
  const MaisDadosPage({super.key});

  @override
  Widget build(BuildContext context) {
    final est = const [
      {'label': 'Unidades ocupadas', 'valor': '92'},
      {'label': 'Vagas de garagem', 'valor': '75'},
      {'label': 'Áreas comuns', 'valor': '8'},
    ];
    final info = const [
      {'label': 'Ano do condomínio', 'valor': '2015'},
      {'label': 'Número de blocos', 'valor': '2'},
      {'label': 'Área total', 'valor': '3.500 m²'},
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('Mais Dados')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('Estatísticas Gerais', style: TextStyle(fontSize: 18)),
          const SizedBox(height: 8),
          ...est.map((e) => CardTile(title: e['label']!, subtitle: e['valor'])),
          const SizedBox(height: 16),
          const Text('Informações Técnicas', style: TextStyle(fontSize: 18)),
          const SizedBox(height: 8),
          ...info
              .map((e) => CardTile(title: e['label']!, subtitle: e['valor'])),
        ],
      ),
    );
  }
}
