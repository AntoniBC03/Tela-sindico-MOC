import 'package:flutter/material.dart';

class Topbar extends StatelessWidget implements PreferredSizeWidget {
  const Topbar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(64);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: const Text('Painel do Síndico'),
      actions: [
        TextButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.notifications_active_outlined),
          label: const Text('Solicitar Urgência'),
        ),
        const SizedBox(width: 8),
        TextButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.support_agent),
          label: const Text('Suporte'),
        ),
        const SizedBox(width: 8),
        IconButton(
            onPressed: () {}, icon: const Icon(Icons.account_circle_outlined)),
        const SizedBox(width: 8),
      ],
    );
  }
}
