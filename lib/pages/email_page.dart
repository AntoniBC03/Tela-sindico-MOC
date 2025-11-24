import 'package:flutter/material.dart';

class EmailPage extends StatelessWidget {
  const EmailPage({super.key});

  @override
  Widget build(BuildContext context) {
    final destino = TextEditingController();
    final assunto = TextEditingController();
    final mensagem = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text('E-mail')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          TextField(
              controller: destino,
              decoration: const InputDecoration(labelText: 'Destinatários')),
          const SizedBox(height: 8),
          TextField(
              controller: assunto,
              decoration: const InputDecoration(labelText: 'Assunto')),
          const SizedBox(height: 8),
          TextField(
            controller: mensagem,
            minLines: 6,
            maxLines: 10,
            decoration: const InputDecoration(labelText: 'Mensagem'),
          ),
          const SizedBox(height: 12),
          FilledButton(onPressed: () {}, child: const Text('Enviar E-mail')),
        ]),
      ),
    );
  }
}
