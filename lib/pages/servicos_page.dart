import 'package:flutter/material.dart';
import '../widgets/panel.dart';

class ServicosPage extends StatelessWidget {
  const ServicosPage({super.key});

  Widget _prestador(String nome, String tel, String especialidade) {
    return Card(
      child: ListTile(
        leading: const Icon(Icons.handyman_outlined),
        title: Text(nome),
        subtitle: Text('Contato: $tel\nEspecialidade: $especialidade'),
        isThreeLine: true,
        trailing: TextButton(onPressed: () {}, child: const Text('Editar')),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        Text('Serviços', style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: 12),
        Align(
          alignment: Alignment.centerRight,
          child: ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.add),
              label: const Text('Novo Prestador')),
        ),
        const SizedBox(height: 12),
        Panel(
          title: 'Cadastro de prestadores de serviço',
          leadingIcon: Icons.build_outlined,
          child: Column(
            children: [
              _prestador(
                  'Encanador', 'José Silva – (11) 98765-4321', 'Hidráulica'),
              _prestador(
                  'Eletricista', 'Carlos Souza – (11) 99876-1234', 'Elétrica'),
              _prestador(
                  'Pintor', 'Roberto Costa – (11) 97655-5678', 'Pintura'),
            ],
          ),
        ),
      ],
    );
  }
}
