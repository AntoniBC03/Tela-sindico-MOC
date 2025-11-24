import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'shell/app_shell.dart';
import 'pages/dashboard_page.dart';
import 'pages/regras_agendamento_page.dart';
import 'pages/relatorios_page.dart';
import 'pages/servicos_page.dart';
import 'pages/dados_gerais_page.dart';
import 'pages/stubs.dart';

final GoRouter appRouter = GoRouter(
  routes: [
    ShellRoute(
      builder: (context, state, child) => AppShell(child: child),
      routes: [
        GoRoute(path: '/', builder: (c, s) => DashboardPage()),

        // Agendamentos
        GoRoute(
            path: '/agendamentos/areas',
            builder: (c, s) => const RegrasAgendamentoPage()),

        // Principais
        GoRoute(path: '/relatorios', builder: (c, s) => const RelatoriosPage()),
        GoRoute(path: '/servicos', builder: (c, s) => const ServicosPage()),
        GoRoute(
            path: '/condominio/dados',
            builder: (c, s) => const DadosGeraisPage()),

        // Stubs para não quebrar a navegação
        GoRoute(
            path: '/assembleias',
            builder: (c, s) => const SimpleStubPage('Assembleias')),
        GoRoute(
            path: '/chamados',
            builder: (c, s) => const SimpleStubPage('Atendimentos')),
        GoRoute(
            path: '/avisos/historico',
            builder: (c, s) =>
                const SimpleStubPage('Histórico de Comunicados')),
        GoRoute(
            path: '/bens',
            builder: (c, s) => const SimpleStubPage('Bens Patrimoniais')),
        GoRoute(
            path: '/chaves', builder: (c, s) => const SimpleStubPage('Chaves')),
        GoRoute(
            path: '/documentos',
            builder: (c, s) => const SimpleStubPage('Documentos')),
        GoRoute(
            path: '/encomendas',
            builder: (c, s) => const SimpleStubPage('Encomendas')),
        GoRoute(
            path: '/facilities',
            builder: (c, s) => const SimpleStubPage('Facilities')),
        GoRoute(
            path: '/liberacao-login',
            builder: (c, s) => const SimpleStubPage('Liberação de Login')),
        GoRoute(
            path: '/mais-dados',
            builder: (c, s) => const SimpleStubPage('Mais Dados')),
        GoRoute(
            path: '/email', builder: (c, s) => const SimpleStubPage('E-mail')),
        GoRoute(
            path: '/ramal', builder: (c, s) => const SimpleStubPage('Ramal')),
        GoRoute(
            path: '/terceirizados',
            builder: (c, s) => const SimpleStubPage('Terceirizados')),
        GoRoute(
            path: '/unidades',
            builder: (c, s) => const SimpleStubPage('Unidades')),
        GoRoute(
            path: '/vagas', builder: (c, s) => const SimpleStubPage('Vagas')),
        GoRoute(
            path: '/visitantes',
            builder: (c, s) => const SimpleStubPage('Visitantes')),
        GoRoute(
            path: '/wifi', builder: (c, s) => const SimpleStubPage('Wi-Fi')),
      ],
    ),
  ],
);
