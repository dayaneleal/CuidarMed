import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/result/result.dart';
import '../../../../core/utils/date_formatter.dart';
import '../../../../core/widgets/app_bottom_navigation.dart';
import '../../../../core/widgets/app_header.dart';
import '../../domain/entities/occurrence.dart';
import '../../domain/repositories/occurrence_repository.dart';
import '../../domain/use_cases/register_occurrence.dart';
import '../controllers/occurrence_controller.dart';

class AgendaPage extends StatefulWidget {
  const AgendaPage({super.key});

  @override
  State<AgendaPage> createState() => _AgendaPageState();
}

class _AgendaPageState extends State<AgendaPage> {
  @override
  void initState() {
    super.initState();
    Future<void>.microtask(() => context.read<OccurrenceController>().load());
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final controller = context.watch<OccurrenceController>();
    final dateLabel = DateFormatter.agenda(controller.selectedDate);
    final dayTitle = _relativeDayTitle(controller.selectedDate);
    final pendingCount = controller.count('pending');
    final administeredCount = controller.count('administered');
    final exceptionsCount = controller.occurrences
        .where((item) => item.status != 'pending')
        .where((item) => item.status != 'administered')
        .length;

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
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _DateNavButton(
                        tooltip: 'Dia anterior',
                        icon: Icons.chevron_left,
                        onPressed: () => controller.selectDate(
                          controller.selectedDate
                              .subtract(const Duration(days: 1)),
                        ),
                      ),
                      Expanded(
                        child: Column(
                          children: [
                            Text(
                              dayTitle,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.w700,
                                color: colors.onSurface,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              dateLabel,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 14,
                                color: colors.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                      _DateNavButton(
                        tooltip: 'Próximo dia',
                        icon: Icons.chevron_right,
                        onPressed: () => controller.selectDate(
                          controller.selectedDate.add(const Duration(days: 1)),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: colors.brandTeal.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: colors.brandTeal.withOpacity(0.3),
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.info_outline,
                          size: 18,
                          color: colors.primary,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'Registre o que aconteceu. Este app não fornece '
                            'orientação clínica.',
                            style: TextStyle(
                              fontSize: 12,
                              color: colors.onPrimaryContainer,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: colors.surfaceContainerLow,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: colors.outlineVariant.withOpacity(0.5),
                      ),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: _SummaryBox(
                            label: 'Pendentes',
                            value: pendingCount,
                            backgroundColor: colors.brandTeal.withOpacity(0.15),
                            valueColor: colors.primary,
                            labelColor: colors.onPrimaryContainer,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: _SummaryBox(
                            label: 'Administrados',
                            value: administeredCount,
                            backgroundColor: colors.successContainer,
                            valueColor: colors.onSuccessContainer,
                            labelColor: colors.onSuccessContainer,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: _SummaryBox(
                            label: 'Exceções',
                            value: exceptionsCount,
                            backgroundColor:
                                colors.brandCoral.withOpacity(0.15),
                            valueColor: colors.secondary,
                            labelColor: colors.secondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  if (controller.isLoading)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 40),
                      child: Center(child: CircularProgressIndicator()),
                    )
                  else if (controller.errorMessage != null)
                    _AgendaErrorCard(
                      message: controller.errorMessage!,
                      onRetry: controller.load,
                    )
                  else if (controller.occurrences.isEmpty)
                    _AgendaEmptyState(
                      onAddMedication: () async {
                        await context.push('/medicamentos/novo');
                        if (mounted) {
                          await controller.load();
                        }
                      },
                    )
                  else
                    ..._buildGroupedOccurrences(controller, colors),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: const AppBottomNavigation(currentIndex: 0),
    );
  }

  List<Widget> _buildGroupedOccurrences(
    OccurrenceController controller,
    AppPalette colors,
  ) {
    final morning = <MedicationOccurrence>[];
    final afternoon = <MedicationOccurrence>[];
    final night = <MedicationOccurrence>[];

    for (final occ in controller.occurrences) {
      final hour = occ.plannedAt.hour;
      if (hour >= 5 && hour < 12) {
        morning.add(occ);
      } else if (hour >= 12 && hour < 18) {
        afternoon.add(occ);
      } else {
        night.add(occ);
      }
    }

    final sections = <Widget>[];
    void addSection(
      String title,
      IconData icon,
      Color badgeBg,
      Color badgeFg,
      List<MedicationOccurrence> items,
    ) {
      if (items.isEmpty) return;
      final pending = items.where((i) => i.isPending).length;
      final done = items.where((i) => i.status == 'administered').length;
      final exc = items.length - pending - done;
      final parts = <String>[];
      if (pending > 0) {
        parts.add('$pending ${pending == 1 ? 'pendente' : 'pendentes'}');
      }
      if (done > 0) {
        parts.add('$done ${done == 1 ? 'administrado' : 'administrados'}');
      }
      if (exc > 0) {
        parts.add('$exc ${exc == 1 ? 'exceção' : 'exceções'}');
      }

      sections.add(
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: badgeBg,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, size: 18, color: badgeFg),
              ),
              const SizedBox(width: 8),
              Text(
                title,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: colors.onSurface,
                ),
              ),
              const Spacer(),
              Text(
                parts.join(' • '),
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: colors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      );
      for (final item in items) {
        sections.add(
          _OccurrenceCard(
            occurrence: item,
            onChanged: controller.load,
          ),
        );
      }
      sections.add(const SizedBox(height: 12));
    }

    addSection(
      'Manhã',
      Icons.wb_sunny_outlined,
      colors.brandAmber.withOpacity(0.2),
      colors.tertiary,
      morning,
    );
    addSection(
      'Tarde',
      Icons.wb_twilight_outlined,
      colors.brandAmber.withOpacity(0.2),
      colors.tertiary,
      afternoon,
    );
    addSection(
      'Noite',
      Icons.nights_stay_outlined,
      colors.brandTeal.withOpacity(0.2),
      colors.primary,
      night,
    );

    return sections;
  }

  String _relativeDayTitle(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final target = DateTime(date.year, date.month, date.day);
    final diff = target.difference(today).inDays;
    if (diff == 0) return 'Hoje';
    if (diff == -1) return 'Ontem';
    if (diff == 1) return 'Amanhã';
    final weekday = DateFormat('EEEE', 'pt_BR').format(date);
    return weekday[0].toUpperCase() + weekday.substring(1);
  }
}

class _DateNavButton extends StatelessWidget {
  const _DateNavButton({
    required this.tooltip,
    required this.icon,
    required this.onPressed,
  });

  final String tooltip;
  final IconData icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Material(
      color: colors.surfaceContainerLow,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(12),
        child: Tooltip(
          message: tooltip,
          child: Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: colors.outlineVariant.withOpacity(0.5),
              ),
            ),
            child: Icon(icon, color: colors.primary),
          ),
        ),
      ),
    );
  }
}

class _SummaryBox extends StatelessWidget {
  const _SummaryBox({
    required this.label,
    required this.value,
    required this.backgroundColor,
    required this.valueColor,
    required this.labelColor,
  });

  final String label;
  final int value;
  final Color backgroundColor;
  final Color valueColor;
  final Color labelColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 10),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(
            '$value',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: valueColor,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: labelColor,
            ),
          ),
        ],
      ),
    );
  }
}

class _AgendaEmptyState extends StatelessWidget {
  const _AgendaEmptyState({required this.onAddMedication});

  final VoidCallback onAddMedication;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Container(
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
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: colors.brandTeal.withOpacity(0.18),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.event_available_outlined,
              size: 30,
              color: colors.primary,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Nenhuma dose programada para este dia',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w700,
              color: colors.onSurface,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Adicione um medicamento com horário programado para acompanhar '
            'a rotina de doses deste dia aqui.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              color: colors.onSurfaceVariant,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: onAddMedication,
              icon: const Icon(Icons.add),
              label: const Text('Adicionar medicamento'),
            ),
          ),
        ],
      ),
    );
  }
}

class _AgendaErrorCard extends StatelessWidget {
  const _AgendaErrorCard({
    required this.message,
    required this.onRetry,
  });

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: colors.errorContainer,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Icon(
            Icons.error_outline,
            color: colors.onErrorContainer,
            size: 32,
          ),
          const SizedBox(height: 10),
          Text(
            message,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: colors.onErrorContainer,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 14),
          OutlinedButton.icon(
            onPressed: onRetry,
            icon: const Icon(Icons.refresh),
            label: const Text('Tentar novamente'),
          ),
        ],
      ),
    );
  }
}

class _OccurrenceCard extends StatelessWidget {
  const _OccurrenceCard({
    required this.occurrence,
    required this.onChanged,
  });

  final MedicationOccurrence occurrence;
  final Future<void> Function() onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final isPending = occurrence.isPending;
    final isAdministered = occurrence.status == 'administered';
    final isException = !isPending && !isAdministered;

    final cardBg = isPending
        ? colors.surfaceContainerLowest
        : isAdministered
            ? colors.surfaceContainerLow
            : colors.brandCoral.withOpacity(0.12);
    final borderColor = isException
        ? colors.brandCoral.withOpacity(0.4)
        : colors.outlineVariant.withOpacity(isPending ? 0.6 : 0.45);

    final plannedText = DateFormat('HH:mm').format(occurrence.plannedAt);
    final actualText = occurrence.actualAt != null
        ? ' • Real ${DateFormat('HH:mm').format(occurrence.actualAt!)}'
        : '';

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      occurrence.medicationName,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: colors.onSurface,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      isPending
                          ? 'Horário previsto $plannedText'
                          : 'Previsto $plannedText$actualText',
                      style: TextStyle(
                        fontSize: 13,
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              if (isPending)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: colors.brandTeal.withOpacity(0.18),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        plannedText,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: colors.primary,
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.schedule,
                          size: 14,
                          color: colors.tertiary,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          'Pendente',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: colors.tertiary,
                          ),
                        ),
                      ],
                    ),
                  ],
                )
              else
                _StatusChip(
                  status: occurrence.status,
                  label: _statusLabel(occurrence.status),
                ),
            ],
          ),
          const SizedBox(height: 12),
          Divider(
            height: 1,
            color: colors.outlineVariant.withOpacity(0.4),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextButton(
                onPressed: () =>
                    context.push('/medicamentos/${occurrence.medicationId}'),
                style: TextButton.styleFrom(
                  foregroundColor: colors.primary,
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                ),
                child: const Text(
                  'Ver detalhes',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
              if (isPending)
                ElevatedButton(
                  onPressed: () => _showRegisterDialog(context),
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(100, 42),
                    padding: const EdgeInsets.symmetric(horizontal: 18),
                  ),
                  child: const Text('Registrar'),
                )
              else
                OutlinedButton.icon(
                  onPressed: () => _showRegisterDialog(context),
                  icon: const Icon(Icons.edit_outlined, size: 16),
                  label: const Text('Corrigir'),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(100, 42),
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Future<void> _showRegisterDialog(BuildContext context) async {
    final colors = AppColors.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final result = await showModalBottomSheet<String>(
      context: context,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'Como registrar esta dose?',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
              ),
            ),
            ListTile(
              leading: Icon(
                Icons.check_circle_outline,
                color: colors.success,
              ),
              title: const Text('Administrado'),
              onTap: () => Navigator.pop(context, 'administered'),
            ),
            ListTile(
              leading: Icon(
                Icons.cancel_outlined,
                color: colors.secondary,
              ),
              title: const Text('Não administrado'),
              onTap: () => Navigator.pop(context, 'notAdministered'),
            ),
            ListTile(
              leading: Icon(Icons.update, color: colors.tertiary),
              title: const Text('Adiado'),
              onTap: () => Navigator.pop(context, 'postponed'),
            ),
            ListTile(
              leading: Icon(Icons.block, color: colors.outline),
              title: const Text('Cancelado'),
              onTap: () => Navigator.pop(context, 'cancelled'),
            ),
          ],
        ),
      ),
    );
    if (result == null) {
      return;
    }
    final useCase = RegisterOccurrence(getIt<OccurrenceRepository>());
    final saveResult = await useCase(
      occurrenceId: occurrence.id,
      status: result,
      actualAt: DateTime.now(),
      correction: !occurrence.isPending,
    );
    if (saveResult is Success<void>) {
      await onChanged();
      messenger.showSnackBar(
        SnackBar(
          backgroundColor: colors.success,
          content: Text(
            'Dose registrada como "${_statusLabel(result)}".',
            style: TextStyle(color: colors.onSuccess),
          ),
        ),
      );
    } else if (saveResult is ErrorResult<void>) {
      messenger.showSnackBar(
        SnackBar(
          backgroundColor: colors.error,
          content: Text(
            saveResult.failure.message,
            style: TextStyle(color: colors.onError),
          ),
        ),
      );
    }
  }

  String _statusLabel(String status) {
    switch (status) {
      case 'administered':
        return 'Administrado';
      case 'notAdministered':
        return 'Não administrado';
      case 'postponed':
        return 'Adiado';
      case 'cancelled':
        return 'Cancelado';
      default:
        return 'Pendente';
    }
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({
    required this.status,
    required this.label,
  });

  final String status;
  final String label;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final isAdministered = status == 'administered';
    final bg = isAdministered
        ? colors.successContainer
        : colors.surfaceContainerLowest;
    final fg = isAdministered ? colors.onSuccessContainer : colors.secondary;
    final icon = isAdministered ? Icons.check_circle : Icons.update;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
        border: isAdministered
            ? null
            : Border.all(color: colors.brandCoral.withOpacity(0.45)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: fg),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: fg,
            ),
          ),
        ],
      ),
    );
  }
}

class OccurrenceProvider extends StatelessWidget {
  const OccurrenceProvider({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => getIt<OccurrenceController>(),
      child: child,
    );
  }
}
