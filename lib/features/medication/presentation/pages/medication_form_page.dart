import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:uuid/uuid.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/result/result.dart';
import '../../../notifications/domain/services/local_notification_service.dart';
import '../../../person_assisted/domain/entities/person_assisted.dart';
import '../../../person_assisted/domain/repositories/person_assisted_repository.dart';
import '../../domain/entities/medication.dart';
import '../../domain/entities/medication_catalog_item.dart';
import '../../domain/entities/schedule.dart';
import '../../domain/repositories/medication_repository.dart';
import '../../domain/use_cases/save_medication.dart';
import '../../domain/use_cases/search_medication_catalog.dart';

class MedicationFormPage extends StatefulWidget {
  const MedicationFormPage({super.key, this.medicationId});

  final String? medicationId;

  @override
  State<MedicationFormPage> createState() => _MedicationFormPageState();
}

class _MedicationFormPageState extends State<MedicationFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _searchMedicationCatalog = getIt<SearchMedicationCatalog>();

  final _nameController = TextEditingController();
  final _nameFocusNode = FocusNode();
  final _strengthController = TextEditingController();
  final _formController = TextEditingController();
  final _instructionController = TextEditingController();
  final _notesController = TextEditingController();
  final _timeController = TextEditingController(text: '08:00');
  final _intervalController = TextEditingController(text: '8');

  String _frequency = 'daily';
  final Set<int> _selectedWeekdays = {};
  late DateTime _startDate;

  List<String> _suggestedStrengths =
      SearchMedicationCatalog.commonStrengths;
  List<String> _suggestedForms = SearchMedicationCatalog.commonForms;

  bool _isLoading = false;
  bool _isSaving = false;
  String? _loadError;
  Medication? _existingMedication;
  MedicationSchedule? _existingSchedule;

  bool get _isEditing => widget.medicationId != null;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _startDate = DateTime(now.year, now.month, now.day);
    if (_isEditing) {
      _loadExisting();
    }
  }

  Future<void> _loadExisting() async {
    setState(() {
      _isLoading = true;
      _loadError = null;
    });
    try {
      final repository = getIt<MedicationRepository>();
      final items = await repository.list(activeOnly: false);
      Medication? found;
      for (final item in items) {
        if (item.id == widget.medicationId) {
          found = item;
          break;
        }
      }
      if (found == null) {
        if (mounted) {
          setState(() {
            _isLoading = false;
            _loadError = 'Medicamento não encontrado.';
          });
        }
        return;
      }
      final schedules = await repository.schedulesFor(found.id);
      final schedule = schedules.isNotEmpty ? schedules.first : null;
      if (mounted) {
        setState(() {
          _existingMedication = found;
          _existingSchedule = schedule;
          _nameController.text = found!.name;
          _strengthController.text = found.strength ?? '';
          _formController.text = found.form ?? '';
          _instructionController.text = found.administrationInstruction ?? '';
          _notesController.text = found.notes ?? '';
          _updateSuggestionsForName(found.name);
          if (schedule != null) {
            _timeController.text = schedule.time;
            _frequency = schedule.frequency;
            _startDate = DateTime(
              schedule.startDate.year,
              schedule.startDate.month,
              schedule.startDate.day,
            );
            _selectedWeekdays
              ..clear()
              ..addAll(schedule.daysOfWeek ?? const []);
            if (schedule.intervalHours != null) {
              _intervalController.text = schedule.intervalHours.toString();
            }
          }
          _isLoading = false;
        });
      }
    } on Object {
      if (mounted) {
        setState(() {
          _isLoading = false;
          _loadError = 'Não foi possível carregar os dados do medicamento.';
        });
      }
    }
  }

  void _updateSuggestionsForName(String name) {
    final matches = _searchMedicationCatalog.searchLocal(name);
    if (matches.isNotEmpty &&
        matches.first.name.toLowerCase() == name.trim().toLowerCase()) {
      _suggestedStrengths = matches.first.strengths.isNotEmpty
          ? matches.first.strengths
          : SearchMedicationCatalog.commonStrengths;
      _suggestedForms = matches.first.forms.isNotEmpty
          ? matches.first.forms
          : SearchMedicationCatalog.commonForms;
    }
  }

  @override
  void dispose() {
    _nameFocusNode.dispose();
    for (final controller in [
      _nameController,
      _strengthController,
      _formController,
      _instructionController,
      _notesController,
      _timeController,
      _intervalController,
    ]) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          _isEditing ? 'Detalhes do medicamento' : 'Adicionar medicamento',
        ),
        actions: [
          if (_isEditing && _existingMedication != null)
            IconButton(
              tooltip: 'Excluir medicamento',
              onPressed: _isSaving ? null : _confirmDelete,
              icon: Icon(Icons.delete_outline, color: colors.error),
            ),
        ],
      ),
      body: SafeArea(
        child: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : _loadError != null
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.medication_outlined,
                            size: 48,
                            color: colors.secondary,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            _loadError!,
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          const SizedBox(height: 16),
                          ElevatedButton(
                            onPressed: () => context.pop(),
                            child: const Text('Voltar para medicamentos'),
                          ),
                        ],
                      ),
                    ),
                  )
                : Form(
                    key: _formKey,
                    child: ListView(
                      padding: const EdgeInsets.all(20),
                      children: [
                        Container(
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
                              Text(
                                'Dados do medicamento',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                  color: colors.onSurface,
                                ),
                              ),
                              const SizedBox(height: 14),
                              RawAutocomplete<MedicationCatalogItem>(
                                textEditingController: _nameController,
                                focusNode: _nameFocusNode,
                                displayStringForOption: (item) => item.name,
                                optionsBuilder: (textEditingValue) async {
                                  return _searchMedicationCatalog(
                                    textEditingValue.text,
                                  );
                                },
                                onSelected: (item) {
                                  setState(() {
                                    _suggestedStrengths =
                                        item.strengths.isNotEmpty
                                            ? item.strengths
                                            : SearchMedicationCatalog
                                                .commonStrengths;
                                    _suggestedForms = item.forms.isNotEmpty
                                        ? item.forms
                                        : SearchMedicationCatalog.commonForms;
                                    if (_formController.text.trim().isEmpty &&
                                        item.forms.isNotEmpty) {
                                      _formController.text = item.forms.first;
                                    }
                                  });
                                },
                                fieldViewBuilder: (
                                  context,
                                  textEditingController,
                                  focusNode,
                                  onFieldSubmitted,
                                ) {
                                  return TextFormField(
                                    controller: textEditingController,
                                    focusNode: focusNode,
                                    textCapitalization:
                                        TextCapitalization.sentences,
                                    decoration: const InputDecoration(
                                      labelText: 'Nome *',
                                      hintText: 'Ex.: Losartana Potássica',
                                    ),
                                    validator: (value) =>
                                        value == null || value.trim().length < 2
                                            ? 'Informe o nome do medicamento.'
                                            : null,
                                  );
                                },
                                optionsViewBuilder:
                                    (context, onSelected, options) {
                                  return Align(
                                    alignment: Alignment.topLeft,
                                    child: Material(
                                      elevation: 4,
                                      borderRadius: BorderRadius.circular(12),
                                      color: colors.surfaceContainer,
                                      child: ConstrainedBox(
                                        constraints: const BoxConstraints(
                                          maxHeight: 220,
                                          maxWidth: 340,
                                        ),
                                        child: ListView.separated(
                                          padding: const EdgeInsets.symmetric(
                                            vertical: 4,
                                          ),
                                          shrinkWrap: true,
                                          itemCount: options.length,
                                          separatorBuilder: (_, __) => Divider(
                                            height: 1,
                                            color: colors.outlineVariant
                                                .withOpacity(0.35),
                                          ),
                                          itemBuilder: (context, index) {
                                            final option =
                                                options.elementAt(index);
                                            final sub = [
                                              if (option.forms.isNotEmpty)
                                                option.forms.first,
                                              if (option.strengths.isNotEmpty)
                                                option.strengths
                                                    .take(3)
                                                    .join(', '),
                                            ].join(' • ');
                                            return ListTile(
                                              dense: true,
                                              title: Text(
                                                option.name,
                                                style: const TextStyle(
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                              subtitle: sub.isEmpty
                                                  ? null
                                                  : Text(
                                                      sub,
                                                      maxLines: 1,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                    ),
                                              onTap: () => onSelected(option),
                                            );
                                          },
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),
                              const SizedBox(height: 14),
                              TextFormField(
                                controller: _strengthController,
                                decoration: const InputDecoration(
                                  labelText: 'Concentração',
                                  hintText: 'Ex.: 50 mg (ou digite outra)',
                                ),
                              ),
                              const SizedBox(height: 8),
                              _QuickPickChips(
                                items: _suggestedStrengths,
                                selectedValue: _strengthController.text.trim(),
                                onSelected: (value) {
                                  setState(
                                    () => _strengthController.text = value,
                                  );
                                },
                              ),
                              const SizedBox(height: 14),
                              TextFormField(
                                controller: _formController,
                                textCapitalization:
                                    TextCapitalization.sentences,
                                decoration: const InputDecoration(
                                  labelText: 'Forma',
                                  hintText: 'Ex.: Comprimido (ou digite outra)',
                                ),
                              ),
                              const SizedBox(height: 8),
                              _QuickPickChips(
                                items: _suggestedForms,
                                selectedValue: _formController.text.trim(),
                                onSelected: (value) {
                                  setState(() => _formController.text = value);
                                },
                              ),
                              const SizedBox(height: 14),
                              TextFormField(
                                controller: _instructionController,
                                textCapitalization:
                                    TextCapitalization.sentences,
                                decoration: const InputDecoration(
                                  labelText: 'Instrução de administração',
                                  hintText: 'Ex.: 1 comprimido após o café',
                                ),
                              ),
                              const SizedBox(height: 12),
                              TextFormField(
                                controller: _notesController,
                                textCapitalization:
                                    TextCapitalization.sentences,
                                decoration: const InputDecoration(
                                  labelText: 'Observações',
                                ),
                                maxLines: 3,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),
                        Container(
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
                              Text(
                                'Programação',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                  color: colors.onSurface,
                                ),
                              ),
                              const SizedBox(height: 14),
                              TextFormField(
                                controller: _timeController,
                                keyboardType: TextInputType.datetime,
                                decoration: InputDecoration(
                                  labelText: 'Horário (24h) *',
                                  hintText: '08:00',
                                  suffixIcon: IconButton(
                                    tooltip: 'Escolher horário',
                                    icon: const Icon(Icons.access_time),
                                    onPressed: _pickTime,
                                  ),
                                ),
                                validator: (value) {
                                  final text = value?.trim() ?? '';
                                  if (!RegExp(r'^([01]\d|2[0-3]):[0-5]\d$')
                                      .hasMatch(text)) {
                                    return 'Informe um horário válido (ex.: 08:00).';
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(height: 12),
                              DropdownButtonFormField<String>(
                                value: _frequency,
                                decoration: const InputDecoration(
                                  labelText: 'Frequência',
                                ),
                                items: const [
                                  DropdownMenuItem(
                                    value: 'daily',
                                    child: Text('Diária'),
                                  ),
                                  DropdownMenuItem(
                                    value: 'weekly',
                                    child: Text('Semanal'),
                                  ),
                                  DropdownMenuItem(
                                    value: 'interval',
                                    child: Text('Intervalo'),
                                  ),
                                  DropdownMenuItem(
                                    value: 'asNeeded',
                                    child: Text('Quando necessário'),
                                  ),
                                ],
                                onChanged: (value) {
                                  if (value != null) {
                                    setState(() => _frequency = value);
                                  }
                                },
                              ),
                              if (_frequency == 'weekly') ...[
                                const SizedBox(height: 12),
                                Text(
                                  'Dias da semana',
                                  style: Theme.of(context).textTheme.titleSmall,
                                ),
                                const SizedBox(height: 8),
                                Wrap(
                                  spacing: 8,
                                  runSpacing: 6,
                                  children: [
                                    for (final day in const [
                                      MapEntry(1, 'Seg'),
                                      MapEntry(2, 'Ter'),
                                      MapEntry(3, 'Qua'),
                                      MapEntry(4, 'Qui'),
                                      MapEntry(5, 'Sex'),
                                      MapEntry(6, 'Sáb'),
                                      MapEntry(7, 'Dom'),
                                    ])
                                      FilterChip(
                                        label: Text(day.value),
                                        selected:
                                            _selectedWeekdays.contains(day.key),
                                        onSelected: (selected) {
                                          setState(() {
                                            if (selected) {
                                              _selectedWeekdays.add(day.key);
                                            } else {
                                              _selectedWeekdays.remove(day.key);
                                            }
                                          });
                                        },
                                      ),
                                  ],
                                ),
                              ],
                              if (_frequency == 'interval') ...[
                                const SizedBox(height: 12),
                                TextFormField(
                                  controller: _intervalController,
                                  keyboardType: TextInputType.number,
                                  decoration: const InputDecoration(
                                    labelText: 'Intervalo em horas *',
                                    hintText: 'Ex.: 8',
                                  ),
                                  validator: (value) {
                                    if (_frequency != 'interval') {
                                      return null;
                                    }
                                    final parsed =
                                        int.tryParse(value?.trim() ?? '');
                                    if (parsed == null || parsed <= 0) {
                                      return 'Informe um intervalo maior que zero.';
                                    }
                                    return null;
                                  },
                                ),
                              ],
                            ],
                          ),
                        ),
                        const SizedBox(height: 20),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: _isSaving ? null : _save,
                            icon: _isSaving
                                ? SizedBox(
                                    width: 18,
                                    height: 18,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: colors.onPrimary,
                                    ),
                                  )
                                : const Icon(Icons.check),
                            label: Text(
                              _isSaving
                                  ? 'Salvando...'
                                  : (_isEditing
                                      ? 'Salvar alterações'
                                      : 'Salvar medicamento'),
                            ),
                          ),
                        ),
                        if (_isEditing && _existingMedication != null) ...[
                          const SizedBox(height: 12),
                          SizedBox(
                            width: double.infinity,
                            child: OutlinedButton.icon(
                              onPressed: _isSaving ? null : _toggleStatus,
                              icon: Icon(
                                _existingMedication!.status == 'active'
                                    ? Icons.pause_circle_outline
                                    : Icons.play_circle_outline,
                                color: colors.secondary,
                              ),
                              label: Text(
                                _existingMedication!.status == 'active'
                                    ? 'Suspender medicamento'
                                    : 'Reativar medicamento',
                                style: TextStyle(
                                  color: colors.secondary,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          SizedBox(
                            width: double.infinity,
                            child: TextButton.icon(
                              onPressed: _isSaving ? null : _confirmDelete,
                              icon: Icon(
                                Icons.delete_forever_outlined,
                                color: colors.error,
                              ),
                              label: Text(
                                'Excluir medicamento',
                                style: TextStyle(
                                  color: colors.error,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
      ),
    );
  }

  Future<void> _pickTime() async {
    final parts = _timeController.text.trim().split(':');
    final initialHour = parts.length == 2 ? (int.tryParse(parts[0]) ?? 8) : 8;
    final initialMinute = parts.length == 2 ? (int.tryParse(parts[1]) ?? 0) : 0;
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(
        hour: initialHour.clamp(0, 23),
        minute: initialMinute.clamp(0, 59),
      ),
    );
    if (picked != null && mounted) {
      final hh = picked.hour.toString().padLeft(2, '0');
      final mm = picked.minute.toString().padLeft(2, '0');
      setState(() => _timeController.text = '$hh:$mm');
    }
  }

  Future<void> _toggleStatus() async {
    final med = _existingMedication;
    if (med == null) return;
    final newStatus = med.status == 'active' ? 'suspended' : 'active';
    setState(() => _isSaving = true);
    try {
      await getIt<MedicationRepository>().setStatus(med.id, newStatus);
      if (newStatus != 'active') {
        await _cancelNotificationsSafely(med.id);
      }
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: AppColors.success,
          content: Text(
            newStatus == 'active'
                ? 'Medicamento reativado com sucesso!'
                : 'Medicamento suspenso.',
          ),
        ),
      );
      context.pop(true);
    } on Object {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            backgroundColor: AppColors.error,
            content: Text(
              'Não foi possível atualizar o status do medicamento.',
            ),
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isSaving = false);
      }
    }
  }

  Future<void> _confirmDelete() async {
    final med = _existingMedication;
    if (med == null) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Excluir medicamento?'),
        content: Text(
          'Esta ação remove permanentemente "${med.name}", sua programação e '
          'os registros vinculados a ele.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.error,
              foregroundColor: AppColors.onError,
            ),
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Excluir'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) {
      return;
    }

    setState(() => _isSaving = true);
    try {
      await getIt<MedicationRepository>().delete(med.id);
      await _cancelNotificationsSafely(med.id);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          backgroundColor: AppColors.success,
          content: Text('Medicamento excluído com sucesso.'),
        ),
      );
      context.pop(true);
    } on Object {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            backgroundColor: AppColors.error,
            content: Text('Não foi possível excluir o medicamento.'),
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isSaving = false);
      }
    }
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          backgroundColor: AppColors.error,
          content: Text('Revise os campos destacados antes de salvar.'),
        ),
      );
      return;
    }
    if (_frequency == 'weekly' && _selectedWeekdays.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          backgroundColor: AppColors.error,
          content: Text('Selecione ao menos um dia da semana.'),
        ),
      );
      return;
    }

    setState(() => _isSaving = true);
    try {
      final repository = getIt<MedicationRepository>();
      var personId = await repository.getPersonAssistedId();
      if (personId == null) {
        final now = DateTime.now().toUtc();
        personId = const Uuid().v4();
        await getIt<PersonAssistedRepository>().save(
          PersonAssisted(
            id: personId,
            name: 'Pessoa assistida',
            createdAt: now,
            updatedAt: now,
          ),
        );
      }

      if (!await _ensureExactAlarmPermission()) {
        return;
      }

      final now = DateTime.now().toUtc();
      final medicationId = _existingMedication?.id ?? const Uuid().v4();
      final scheduleId = _existingSchedule?.id ?? const Uuid().v4();
      final weekdays = _selectedWeekdays.toList()..sort();
      final normalizedTime = _timeController.text.trim();

      final result = await SaveMedication(repository)(
        medication: Medication(
          id: medicationId,
          personAssistedId: _existingMedication?.personAssistedId ?? personId,
          name: _nameController.text.trim(),
          strength: _strengthController.text.trim(),
          form: _formController.text.trim(),
          administrationInstruction: _instructionController.text.trim(),
          notes: _notesController.text.trim(),
          status: _existingMedication?.status ?? 'active',
          createdAt: _existingMedication?.createdAt ?? now,
          updatedAt: now,
        ),
        schedule: MedicationSchedule(
          id: scheduleId,
          medicationId: medicationId,
          time: normalizedTime,
          frequency: _frequency,
          daysOfWeek: _frequency == 'weekly' ? weekdays : null,
          intervalHours: _frequency == 'interval'
              ? int.tryParse(_intervalController.text.trim())
              : null,
          startDate: _startDate,
          status: _existingSchedule?.status ?? 'active',
          createdAt: _existingSchedule?.createdAt ?? now,
          updatedAt: now,
        ),
      );

      if (!mounted) {
        return;
      }

      if (result is Success<void>) {
        final notificationsScheduled = await _scheduleNotificationsSafely(
          medicationId: medicationId,
          timeText: normalizedTime,
        );
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: AppColors.success,
            content: Text(
              notificationsScheduled
                  ? (_isEditing
                      ? 'Medicamento atualizado com sucesso!'
                      : 'Medicamento salvo com sucesso!')
                  : 'Medicamento salvo, mas o lembrete precisa de permissão.',
            ),
          ),
        );
        context.pop(true);
      } else if (result is ErrorResult<void>) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: AppColors.error,
            content: Text(result.failure.message),
          ),
        );
      }
    } on Object {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            backgroundColor: AppColors.error,
            content: Text(
              'Ocorreu um erro ao salvar o medicamento. Tente novamente.',
            ),
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isSaving = false);
      }
    }
  }

  Future<bool> _scheduleNotificationsSafely({
    required String medicationId,
    required String timeText,
  }) async {
    if (_frequency == 'asNeeded') return true;
    try {
      final time = timeText.split(':');
      final now = DateTime.now();
      var scheduledAt = DateTime(
        now.year,
        now.month,
        now.day,
        int.parse(time[0]),
        int.parse(time[1]),
      );
      if (scheduledAt.isBefore(now)) {
        scheduledAt = scheduledAt.add(const Duration(days: 1));
      }

      final notificationService = getIt<LocalNotificationService>();
      if (_frequency == 'weekly') {
        for (final weekday in _selectedWeekdays) {
          await notificationService.scheduleMedication(
            id: medicationId.hashCode + weekday,
            title: _nameController.text.trim(),
            scheduledAt: scheduledAt,
            recurrence: 'weekly',
            weekday: weekday,
          );
        }
      } else {
        await notificationService.scheduleMedication(
          id: medicationId.hashCode,
          title: _nameController.text.trim(),
          scheduledAt: scheduledAt,
          recurrence: _frequency == 'daily' ? 'daily' : 'once',
        );
      }
      return true;
    } on Object {
      return false;
    }
  }

  Future<bool> _ensureExactAlarmPermission() async {
    if (_frequency == 'asNeeded') {
      return true;
    }
    final notificationService = getIt<LocalNotificationService>();
    if (await notificationService.canScheduleExactAlarms()) {
      return true;
    }
    if (!mounted) {
      return false;
    }
    final shouldOpenSettings = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Permitir lembrete de medicamento'),
        content: const Text(
          'Para tocar o lembrete no horário programado, o CuidarMed precisa '
          'de acesso a alarmes exatos. Você será levado às configurações do '
          'Android para permitir essa opção.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Agora não'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Abrir configurações'),
          ),
        ],
      ),
    );
    if (shouldOpenSettings != true || !mounted) {
      return false;
    }
    final granted = await notificationService.ensureExactAlarmPermission();
    if (!granted && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Ative alarmes exatos nas configurações e tente salvar novamente.',
          ),
        ),
      );
    }
    return granted;
  }

  Future<void> _cancelNotificationsSafely(String medicationId) async {
    try {
      final notificationService = getIt<LocalNotificationService>();
      await notificationService.cancel(medicationId.hashCode);
      for (var weekday = 1; weekday <= 7; weekday++) {
        await notificationService.cancel(medicationId.hashCode + weekday);
      }
    } on Object {
      // Ignore notification cancellation errors.
    }
  }
}

class _QuickPickChips extends StatelessWidget {
  const _QuickPickChips({
    required this.items,
    required this.selectedValue,
    required this.onSelected,
  });

  final List<String> items;
  final String selectedValue;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) return const SizedBox.shrink();
    final colors = AppColors.of(context);
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (final item in items)
            Padding(
              padding: const EdgeInsets.only(right: 6),
              child: ActionChip(
                label: Text(
                  item,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: selectedValue.toLowerCase() == item.toLowerCase()
                        ? colors.onPrimary
                        : colors.onSurfaceVariant,
                  ),
                ),
                backgroundColor:
                    selectedValue.toLowerCase() == item.toLowerCase()
                        ? colors.primary
                        : colors.surfaceContainer,
                side: BorderSide(
                  color: colors.outlineVariant.withOpacity(0.6),
                ),
                shape: const StadiumBorder(),
                onPressed: () => onSelected(item),
              ),
            ),
        ],
      ),
    );
  }
}
