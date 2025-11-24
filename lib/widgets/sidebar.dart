import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../theme.dart';

class Sidebar extends StatelessWidget {
  final String currentPath;
  const Sidebar({super.key, required this.currentPath});

  @override
  Widget build(BuildContext context) {
    final items = <_Item>[
      _Item(icon: Icons.dashboard, label: 'Dashboard', path: '/'),
      _Item(
          icon: Icons.event,
          label: 'Agendamentos',
          path: '/agendamentos/areas'),
      _Item(icon: Icons.groups, label: 'Assembleias', path: '/assembleias'),
      _Item(
          icon: Icons.support_agent, label: 'Atendimentos', path: '/chamados'),
      _Item(icon: Icons.campaign, label: 'Avisos', path: '/avisos/historico'),
      _Item(icon: Icons.inventory_2, label: 'Bens Patrimoniais', path: '/bens'),
      _Item(icon: Icons.vpn_key, label: 'Chaves', path: '/chaves'),
      _Item(
          icon: Icons.apartment,
          label: 'Condomínio',
          path: '/condominio/dados'),
      _Item(icon: Icons.description, label: 'Documentos', path: '/documentos'),
      _Item(
          icon: Icons.local_shipping, label: 'Encomendas', path: '/encomendas'),
      _Item(icon: Icons.home_work, label: 'Facilities', path: '/facilities'),
      _Item(
          icon: Icons.lock_open,
          label: 'Liberação de Login',
          path: '/liberacao-login'),
      _Item(icon: Icons.dataset, label: 'Mais Dados', path: '/mais-dados'),
      _Item(icon: Icons.email, label: 'E-mail', path: '/email'),
      _Item(icon: Icons.call, label: 'Ramal', path: '/ramal'),
      _Item(icon: Icons.summarize, label: 'Relatórios', path: '/relatorios'),
      _Item(icon: Icons.build, label: 'Serviços', path: '/servicos'),
      _Item(
          icon: Icons.engineering,
          label: 'Terceirizados',
          path: '/terceirizados'),
      _Item(icon: Icons.holiday_village, label: 'Unidades', path: '/unidades'),
      _Item(icon: Icons.local_parking, label: 'Vagas', path: '/vagas'),
      _Item(icon: Icons.badge, label: 'Visitantes', path: '/visitantes'),
      _Item(icon: Icons.wifi, label: 'Wi-Fi', path: '/wifi'),
    ];

    return Material(
      // <-- ESSENCIAL: adiciona o contexto Material
      color: AppTheme.sidebar,
      child: Container(
        width: 248,
        child: Column(
          children: [
            const SizedBox(height: 18),
            Row(
              children: [
                const SizedBox(width: 16),
                Icon(Icons.apartment, color: AppTheme.sidebarText),
                const SizedBox(width: 10),
                Text(
                  'Sistema de Condomínio',
                  style: TextStyle(
                    color: AppTheme.sidebarText,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(vertical: 6),
                itemCount: items.length,
                separatorBuilder: (_, __) => const SizedBox(height: 2),
                itemBuilder: (context, i) {
                  final it = items[i];
                  final selected = currentPath == it.path;
                  return InkWell(
                    onTap: () => context.go(it.path),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 12),
                      decoration: BoxDecoration(
                        color: selected
                            ? Colors.white.withOpacity(.06)
                            : Colors.transparent,
                      ),
                      child: Row(
                        children: [
                          Icon(it.icon, color: AppTheme.sidebarText, size: 18),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              it.label,
                              style: TextStyle(
                                color: AppTheme.sidebarText,
                                fontSize: 13.5,
                              ),
                            ),
                          ),
                          if (selected)
                            Container(
                              width: 3,
                              height: 22,
                              color: AppTheme.primary,
                            ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Item {
  final IconData icon;
  final String label;
  final String path;
  _Item({required this.icon, required this.label, required this.path});
}
