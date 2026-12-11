import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/utils/date_formatter.dart';
import '../../../../core/widgets/app_bottom_navigation.dart';
import '../../../../core/widgets/app_header.dart';
import '../../domain/entities/history_entry.dart';
import '../controllers/history_controller.dart';

class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key});

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  @override
  void initState() {
    super.initState();
    Future<void>.microtask(() => context.read<HistoryController>().load());
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final controller = context.watch<HistoryController>();
    return Scaffold(
      body: Column(
        children: [
          const AppHeader(),
          Expanded(
            child: RefreshIndicator(
              onRefresh: controller.load,
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
                children: [
                  Text(
                    'Histórico de alterações',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                      color: colors.onSurface,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Registro cronológico das mudanças na farmacoterapia para '
                    'consulta em atendimentos.',
                    style: TextStyle(
                      fontSize: 14,
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 16),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        for (final filter in const [
                          'Todas',
                          'Ajuste',
                          'Inclusão',
                          'Suspensão',
                        ])
                          Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: _HistoryFilterChip(
                              label: filter,
                              selected: controller.filter == filter,
                              onTap: () => controller.selectFilter(filter),
                            ),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  if (controller.isLoading)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 40),
                      child: Center(child: CircularProgressIndicator()),
                    )
                  else if (controller.errorMessage != null)
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: colors.errorContainer,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        children: [
                          Text(
                            controller.errorMessage!,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: colors.onErrorContainer,
                            ),
                          ),
                          const SizedBox(height: 12),
                          OutlinedButton(
                            onPressed: controller.load,
                            child: const Text('Tentar novamente'),
                          ),
                        ],
                      ),
                    )
                  else if (controller.entries.isEmpty)
                    Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: colors.surfaceContainerLow,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: colors.outlineVariant.withOpacity(0.45),
                        ),
                      ),
                      child: Column(
                        children: [
                          Icon(
                            Icons.history_outlined,
                            size: 36,
                            color: colors.primary.withOpacity(0.8),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'Nenhuma alteração registrada.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: colors.onSurface,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Inclusões, ajustes e suspensões de medicamentos '
                            'aparecerão aqui em ordem cronológica.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 13,
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    )
                  else
                    ...controller.entries.map(_HistoryCard.new),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: const AppBottomNavigation(currentIndex: 2),
    );
  }
}

class _HistoryFilterChip extends StatelessWidget {
  const _HistoryFilterChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Semantics(
      key: ValueKey('history-filter-$label'),
      button: true,
      selected: selected,
      label: label,
      child: Material(
        color: selected ? colors.primary : colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(999),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(999),
          child: Container(
            constraints: const BoxConstraints(minHeight: 44),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(999),
              border: Border.all(
                color: selected ? colors.primary : colors.outlineVariant,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (selected) ...[
                  Icon(
                    Icons.check_circle_rounded,
                    size: 18,
                    color: colors.onPrimary,
                  ),
                  const SizedBox(width: 6),
                ],
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 13,
                    color:
                        selected ? colors.onPrimary : colors.onSurfaceVariant,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _HistoryCard extends StatelessWidget {
  const _HistoryCard(this.entry);

  final HistoryEntry entry;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final badgeStyle = _badgeStyleFor(entry.kind, colors);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: colors.outlineVariant.withOpacity(0.45),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: badgeStyle.backgroundColor,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      badgeStyle.icon,
                      size: 14,
                      color: badgeStyle.foregroundColor,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      entry.kind,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: badgeStyle.foregroundColor,
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              Text(
                DateFormatter.short(entry.recordedAt),
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: colors.onSurfaceVariant,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            entry.title,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: colors.onSurface,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            entry.description,
            style: TextStyle(
              fontSize: 14,
              color: colors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 10),
          Divider(
            height: 1,
            color: colors.outlineVariant.withOpacity(0.35),
          ),
          const SizedBox(height: 8),
          Text(
            entry.actor,
            style: TextStyle(
              fontSize: 12,
              color: colors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  _BadgeStyle _badgeStyleFor(String kind, AppPalette colors) {
    final lower = kind.toLowerCase();
    if (lower.contains('inclus')) {
      return _BadgeStyle(
        backgroundColor: colors.successContainer,
        foregroundColor: colors.onSuccessContainer,
        icon: Icons.add_circle_outline,
      );
    }
    if (lower.contains('suspens')) {
      return _BadgeStyle(
        backgroundColor: colors.brandCoral.withOpacity(0.2),
        foregroundColor: colors.secondary,
        icon: Icons.pause_circle_outline,
      );
    }
    return _BadgeStyle(
      backgroundColor: colors.brandAmber.withOpacity(0.22),
      foregroundColor: colors.tertiary,
      icon: Icons.edit_note,
    );
  }
}

class _BadgeStyle {
  const _BadgeStyle({
    required this.backgroundColor,
    required this.foregroundColor,
    required this.icon,
  });

  final Color backgroundColor;
  final Color foregroundColor;
  final IconData icon;
}

class HistoryProvider extends StatelessWidget {
  const HistoryProvider({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => getIt<HistoryController>(),
      child: child,
    );
  }
}
