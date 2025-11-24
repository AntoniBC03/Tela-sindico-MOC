import 'package:flutter/material.dart';
import '../repository/mock_data.dart';
import '../widgets/card_tile.dart';

class DocumentosPage extends StatelessWidget {
  const DocumentosPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Documentos')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: mockDocs
            .map((d) => CardTile(
                  title: d.nome,
                  subtitle: 'Tamanho: ${d.tamanho} • Upload: ${d.dataUpload}',
                  trailing: Wrap(spacing: 8, children: [
                    TextButton(onPressed: () {}, child: const Text('Baixar')),
                    TextButton(
                        onPressed: () {}, child: const Text('Visualizar')),
                  ]),
                ))
            .toList(),
      ),
      floatingActionButton: FloatingActionButton.extended(
          onPressed: () {}, label: const Text('Upload Documento')),
    );
  }
}
