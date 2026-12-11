import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/occurrence/presentation/pages/agenda_page.dart';
import '../../features/history/presentation/pages/history_page.dart';
import '../../features/export/presentation/pages/export_page.dart';
import '../../features/settings/presentation/pages/settings_page.dart';
import '../../features/medication/presentation/pages/medication_form_page.dart';
import '../../features/medication/presentation/pages/medication_list_page.dart';
import '../../features/person_assisted/presentation/pages/person_assisted_page.dart';

final appRouter = GoRouter(
  initialLocation: '/inicio',
  errorBuilder: (context, state) => Scaffold(
    appBar: AppBar(title: const Text('Página não encontrada')),
    body: SafeArea(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.info_outline,
                size: 48,
                color: Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(height: 16),
              Text(
                'Não foi possível abrir esta tela.',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              Text(
                'Tente voltar para a tela inicial e acessar novamente.',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: () => context.go('/inicio'),
                icon: const Icon(Icons.home_outlined),
                label: const Text('Voltar para o início'),
              ),
            ],
          ),
        ),
      ),
    ),
  ),
  routes: [
    GoRoute(
      path: '/aviso',
      redirect: (_, __) => '/inicio',
    ),
    GoRoute(
      path: '/inicio',
      builder: (_, __) => const OccurrenceProvider(child: AgendaPage()),
    ),
    GoRoute(
      path: '/pessoa-assistida',
      builder: (_, __) => const PersonAssistedProvider(
        child: PersonAssistedPage(),
      ),
    ),
    GoRoute(
      path: '/medicamentos',
      builder: (_, __) => const MedicationProvider(
        child: MedicationListPage(),
      ),
    ),
    GoRoute(
      path: '/medicamentos/novo',
      builder: (_, __) => const MedicationFormPage(),
    ),
    GoRoute(
      path: '/medicamentos/:id',
      builder: (_, state) => MedicationFormPage(
        medicationId: state.params['id'],
      ),
    ),
    GoRoute(
      path: '/historico',
      builder: (_, __) => const HistoryProvider(child: HistoryPage()),
    ),
    GoRoute(
      path: '/exportar',
      builder: (_, __) => const ExportPage(),
    ),
    GoRoute(
      path: '/config',
      builder: (_, __) => const SettingsProvider(child: SettingsPage()),
    ),
  ],
);
