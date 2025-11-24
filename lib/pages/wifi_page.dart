import 'package:flutter/material.dart';
import '../repository/mock_data.dart';

class WifiPage extends StatelessWidget {
  const WifiPage({super.key});

  @override
  Widget build(BuildContext context) {
    final p = mockWifi['principal']!;
    final g = mockWifi['visitantes']!;
    InputDecoration _dec(String l) => InputDecoration(
        labelText: l, border: const OutlineInputBorder(), isDense: true);

    return Scaffold(
      appBar: AppBar(title: const Text('Wi-Fi')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Expanded(
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Wi-Fi Principal',
                            style: TextStyle(fontSize: 18)),
                        const SizedBox(height: 8),
                        TextField(
                            controller: TextEditingController(text: p['ssid']),
                            decoration: _dec('SSID')),
                        const SizedBox(height: 8),
                        TextField(
                            controller: TextEditingController(text: p['senha']),
                            decoration: _dec('Senha')),
                        const SizedBox(height: 12),
                        FilledButton(
                            onPressed: () {},
                            child: const Text('Salvar Configurações')),
                      ]),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Wi-Fi Visitantes',
                            style: TextStyle(fontSize: 18)),
                        const SizedBox(height: 8),
                        TextField(
                            controller: TextEditingController(text: g['ssid']),
                            decoration: _dec('SSID')),
                        const SizedBox(height: 8),
                        TextField(
                            controller: TextEditingController(text: g['senha']),
                            decoration: _dec('Senha')),
                        const SizedBox(height: 12),
                        FilledButton(
                            onPressed: () {},
                            child: const Text('Salvar Configurações')),
                      ]),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
