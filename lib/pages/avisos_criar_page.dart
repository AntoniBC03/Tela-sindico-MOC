import 'package:flutter/material.dart';

class AvisosCriarPage extends StatelessWidget {
  const AvisosCriarPage({super.key});

  @override
  Widget build(BuildContext context) {
    final titulo = TextEditingController();
    final mensagem = TextEditingController();
    String prioridade = 'Normal';

    return Scaffold(
      appBar: AppBar(title: const Text('Criar e Publicar Aviso')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: StatefulBuilder(
          builder: (_, setState) => Column(
            children: [
              TextField(
                  controller: titulo,
                  decoration: const InputDecoration(labelText: 'Título')),
              const SizedBox(height: 8),
              TextField(
                controller: mensagem,
                minLines: 4,
                maxLines: 6,
                decoration: const InputDecoration(labelText: 'Mensagem'),
              ),
              const SizedBox(height: 8),
              DropdownButton<String>(
                value: prioridade,
                items: const [
                  DropdownMenuItem(value: 'Normal', child: Text('Normal')),
                  DropdownMenuItem(value: 'Alta', child: Text('Alta')),
                ],
                onChanged: (v) => setState(() => prioridade = v ?? 'Normal'),
              ),
              const SizedBox(height: 12),
              FilledButton(
                  onPressed: () {}, child: const Text('Publicar Aviso')),
            ],
          ),
        ),
      ),
    );
  }
}
