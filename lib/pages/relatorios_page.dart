import 'package:flutter/material.dart';
import '../widgets/panel.dart';

class RelatoriosPage extends StatelessWidget {
  const RelatoriosPage({super.key});

  Widget _linha(String titulo, String categoria) {
    return Card(
      child: ListTile(
        leading: const Icon(Icons.insert_drive_file_outlined),
        title: Text(titulo),
        subtitle: Text('Mês/2024 – $categoria'),
        trailing: Wrap(spacing: 8, children: [
          OutlinedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.picture_as_pdf),
              label: const Text('Gerar PDF')),
          OutlinedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.table_chart_outlined),
              label: const Text('Gerar Excel')),
        ]),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        Text('Relatórios', style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: 12),
        Panel(
          title: 'Relatórios administrativos do condomínio',
          leadingIcon: Icons.summarize_outlined,
          child: Column(
            children: [
              _linha('Relatório de Inadimplência', 'Financeiro'),
              _linha('Relatório de Manutenções', 'Operacional'),
              _linha('Relatório de Uso de Áreas', 'Agendamentos'),
              _linha('Relatório de Atendimentos', 'Chamados'),
            ],
          ),
        ),
      ],
    );
  }
}
