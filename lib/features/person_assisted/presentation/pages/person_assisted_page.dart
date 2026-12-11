import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';

import '../../../../core/di/service_locator.dart';
import '../../../../core/utils/date_formatter.dart';
import '../../domain/entities/person_assisted.dart';
import '../controllers/person_assisted_controller.dart';

class PersonAssistedPage extends StatefulWidget {
  const PersonAssistedPage({super.key});

  @override
  State<PersonAssistedPage> createState() => _PersonAssistedPageState();
}

class _PersonAssistedPageState extends State<PersonAssistedPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _notesController = TextEditingController();
  DateTime? _birthDate;

  @override
  void initState() {
    super.initState();
    Future<void>.microtask(() async {
      final controller = context.read<PersonAssistedController>();
      await controller.load();
      if (!mounted || controller.person == null) {
        return;
      }
      _nameController.text = controller.person!.name;
      _notesController.text = controller.person!.notes ?? '';
      _birthDate = controller.person!.birthDate;
      setState(() {});
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<PersonAssistedController>();
    return Scaffold(
      appBar: AppBar(title: const Text('Pessoa assistida')),
      body: controller.isLoading
          ? const Center(child: CircularProgressIndicator())
          : SafeArea(
              child: Form(
                key: _formKey,
                child: ListView(
                  padding: const EdgeInsets.all(20),
                  children: [
                    Text(
                      'Dados da pessoa assistida',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 20),
                    TextFormField(
                      controller: _nameController,
                      decoration: const InputDecoration(
                        labelText: 'Nome',
                        hintText: 'Nome completo',
                      ),
                      validator: (value) =>
                          value == null || value.trim().length < 2
                              ? 'Informe um nome válido.'
                              : null,
                    ),
                    const SizedBox(height: 16),
                    OutlinedButton.icon(
                      onPressed: () async {
                        final now = DateTime.now();
                        final selected = await showDatePicker(
                          context: context,
                          initialDate: _birthDate ?? DateTime(now.year - 70),
                          firstDate: DateTime(1900),
                          lastDate: now,
                        );
                        if (selected != null) {
                          setState(() => _birthDate = selected);
                        }
                      },
                      icon: const Icon(Icons.calendar_month_outlined),
                      label: Text(
                        _birthDate == null
                            ? 'Adicionar data de nascimento'
                            : DateFormatter.short(_birthDate!),
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _notesController,
                      decoration: const InputDecoration(
                        labelText: 'Observações',
                        alignLabelWithHint: true,
                      ),
                      maxLines: 4,
                    ),
                    if (controller.errorMessage != null) ...[
                      const SizedBox(height: 12),
                      Text(
                        controller.errorMessage!,
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.error,
                        ),
                      ),
                    ],
                    const SizedBox(height: 24),
                    ElevatedButton(
                      onPressed: () async {
                        if (!_formKey.currentState!.validate()) {
                          return;
                        }
                        final now = DateTime.now().toUtc();
                        final previous = controller.person;
                        final saved = await controller.save(
                          PersonAssisted(
                            id: previous?.id ?? const Uuid().v4(),
                            name: _nameController.text,
                            birthDate: _birthDate,
                            notes: _notesController.text,
                            createdAt: previous?.createdAt ?? now,
                            updatedAt: now,
                          ),
                        );
                        if (saved && context.mounted) {
                          Navigator.of(context).pop();
                        }
                      },
                      child: const Text('Salvar'),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}

class PersonAssistedProvider extends StatelessWidget {
  const PersonAssistedProvider({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => getIt<PersonAssistedController>(),
      child: child,
    );
  }
}
