import 'package:flutter/material.dart';
import '../widgets/panel.dart';

class RegrasAgendamentoPage extends StatelessWidget {
  const RegrasAgendamentoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        Text('Regras de Agendamento',
            style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: 12),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Coluna principal
            Expanded(
              flex: 3,
              child: Column(
                children: [
                  Panel(
                    title: 'Configuração de Escopo',
                    leadingIcon: Icons.tune,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        DropdownButtonFormField<String>(
                          value: 'Selecione uma área base',
                          items: const [
                            DropdownMenuItem(
                                value: 'Selecione uma área base',
                                child: Text('Selecione uma área base')),
                            DropdownMenuItem(
                                value: 'Salão de Festas',
                                child: Text('Salão de Festas')),
                            DropdownMenuItem(
                                value: 'Quadra', child: Text('Quadra')),
                            DropdownMenuItem(
                                value: 'Churrasqueira',
                                child: Text('Churrasqueira')),
                          ],
                          onChanged: (_) {},
                        ),
                        const SizedBox(height: 12),
                        DropdownButtonFormField<String>(
                          value: 'Selecione tipo de agendamentos',
                          items: const [
                            DropdownMenuItem(
                                value: 'Selecione tipo de agendamentos',
                                child: Text('Selecione tipo de agendamentos')),
                            DropdownMenuItem(
                                value: 'Reserva simples',
                                child: Text('Reserva simples')),
                            DropdownMenuItem(
                                value: 'Reserva com taxa',
                                child: Text('Reserva com taxa')),
                          ],
                          onChanged: (_) {},
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            ElevatedButton.icon(
                                onPressed: () {},
                                icon: const Icon(Icons.save),
                                label: const Text('Salvar')),
                            const SizedBox(width: 8),
                            OutlinedButton.icon(
                                onPressed: () {},
                                icon: const Icon(Icons.lock_clock),
                                label:
                                    const Text('Bloquear Datas Específicas')),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Panel(
                    title: 'Regras Ativas',
                    leadingIcon: Icons.rule,
                    child: Column(
                      children: List.generate(3, (i) {
                        final titulos = [
                          'Salão de Festas',
                          'Churrasqueira',
                          'Quadra'
                        ];
                        final descs = [
                          'Máximo 2 reservas por unidade.',
                          'Máximo 2 horas de antecedência.',
                          'Inclusão até 24h.',
                        ];
                        return Card(
                          child: ListTile(
                            title: Text(titulos[i]),
                            subtitle: Text(descs[i]),
                            trailing: TextButton(
                                onPressed: () {}, child: const Text('Editar')),
                          ),
                        );
                      }),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            // Coluna lateral (destaques, campanhas, calendário)
            Expanded(
              flex: 2,
              child: Column(
                children: [
                  Panel(
                    title: 'Destaques',
                    leadingIcon: Icons.star_border,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        ListTile(
                          dense: true,
                          title: Text('3 Agendamentos'),
                          subtitle: Text('2 incidentes'),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Panel(
                    title: 'Campanhas',
                    leadingIcon: Icons.campaign_outlined,
                    child: SizedBox(
                      height: 56,
                      child: ElevatedButton(
                          onPressed: () {}, child: const Text('Ver Detalhes')),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Panel(
                    title: 'Calendário do Condomínio',
                    leadingIcon: Icons.calendar_today_outlined,
                    child: Container(
                      height: 180,
                      alignment: Alignment.center,
                      child: const Text('Calendário — placeholder',
                          style: TextStyle(color: Colors.grey)),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}
