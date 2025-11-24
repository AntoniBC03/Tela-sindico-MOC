import 'package:flutter/material.dart';
import '../repository/mock_data.dart';
import '../widgets/card_tile.dart';

class FacilitiesPage extends StatelessWidget {
  const FacilitiesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Facilities')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: mockFacilities
            .map((f) => CardTile(
                  title: f['titulo'],
                  subtitle:
                      'Prestador: ${f['prestador']} • ${f['contato']} • Próx. visita: ${f['proximaVisita']}',
                  trailing: TextButton(
                      onPressed: () {}, child: const Text('Ver Detalhe')),
                ))
            .toList(),
      ),
      floatingActionButton: FloatingActionButton.extended(
          onPressed: () {}, label: const Text('Novo Serviço')),
    );
  }
}
