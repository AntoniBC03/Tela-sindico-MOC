import 'package:flutter/material.dart';
import '../widgets/panel.dart';

class DadosGeraisPage extends StatelessWidget {
  const DadosGeraisPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        Text('Dados Gerais', style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: 12),
        Panel(
          title: 'Informações do Condomínio',
          leadingIcon: Icons.info_outline,
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                      child: TextField(
                          decoration: const InputDecoration(
                              labelText: 'Nome do Condomínio'))),
                  const SizedBox(width: 12),
                  Expanded(
                      child: TextField(
                          decoration:
                              const InputDecoration(labelText: 'CNPJ'))),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                      child: TextField(
                          decoration:
                              const InputDecoration(labelText: 'Endereço'))),
                  const SizedBox(width: 12),
                  Expanded(
                      child: TextField(
                          decoration:
                              const InputDecoration(labelText: 'Cidade'))),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                      child: TextField(
                          decoration:
                              const InputDecoration(labelText: 'Telefone'))),
                  const SizedBox(width: 12),
                  Expanded(
                      child: TextField(
                          decoration:
                              const InputDecoration(labelText: 'E-mail'))),
                ],
              ),
              const SizedBox(height: 12),
              Align(
                alignment: Alignment.centerLeft,
                child: ElevatedButton(
                    onPressed: () {}, child: const Text('Salvar Alterações')),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
