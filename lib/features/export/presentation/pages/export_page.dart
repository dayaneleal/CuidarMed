import 'package:flutter/material.dart';
import 'package:drift/drift.dart';

import '../../../../core/di/service_locator.dart';
import '../../../../core/utils/date_formatter.dart';
import '../../../settings/data/database/app_database.dart';
import '../../domain/services/report_export_service.dart';

class ExportPage extends StatefulWidget {
  const ExportPage({super.key});

  @override
  State<ExportPage> createState() => _ExportPageState();
}

class _ExportPageState extends State<ExportPage> {
  bool _isExporting = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Exportar dados')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Text(
              'Gere um resumo local para consulta durante atendimentos.',
            ),
            const SizedBox(height: 16),
            const Text(
              'O arquivo contém dados atuais e eventos registrados. '
              'O compartilhamento é iniciado somente por você.',
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: _isExporting ? null : () => _exportPdf(),
              icon: const Icon(Icons.picture_as_pdf_outlined),
              label: const Text('Gerar PDF'),
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: _isExporting ? null : () => _exportText(),
              icon: const Icon(Icons.text_snippet_outlined),
              label: const Text('Compartilhar texto'),
            ),
          ],
        ),
      ),
    );
  }

  Future<String> _buildContent() async {
    final database = getIt<AppDatabase>();
    final person = await (database.select(database.personsAssisted)..limit(1))
        .getSingleOrNull();
    final medications = await database.select(database.medications).get();
    final events = await (database.select(database.recordEvents)
          ..orderBy([(row) => OrderingTerm.desc(row.recordedAt)]))
        .get();
    final buffer = StringBuffer()
      ..writeln('CuidarMed')
      ..writeln(
        'Gerado em ${DateFormatter.shortWithTime(DateTime.now())}',
      )
      ..writeln()
      ..writeln('Pessoa assistida: ${person?.name ?? 'Não cadastrada'}')
      ..writeln()
      ..writeln('Medicamentos atuais');
    for (final medication in medications) {
      buffer.writeln('- ${medication.name} (${medication.status})');
    }
    buffer
      ..writeln()
      ..writeln('Eventos registrados');
    for (final event in events) {
      buffer.writeln(
        '- ${DateFormatter.shortWithTime(event.recordedAt)} '
        '${event.eventType}: ${event.payload}',
      );
    }
    buffer
      ..writeln()
      ..writeln(
        'Este relatório é uma ferramenta de organização e registro. '
        'Não oferece diagnóstico, prescrição ou recomendação clínica.',
      );
    return buffer.toString();
  }

  Future<void> _exportPdf() async {
    setState(() => _isExporting = true);
    try {
      final content = await _buildContent();
      final bytes =
          await getIt<ReportExportService>().createPdf(content: content);
      await getIt<ReportExportService>()
          .sharePdf(bytes, 'cuidarmed-resumo.pdf');
    } finally {
      if (mounted) {
        setState(() => _isExporting = false);
      }
    }
  }

  Future<void> _exportText() async {
    setState(() => _isExporting = true);
    try {
      final content = await _buildContent();
      await getIt<ReportExportService>()
          .shareText(content, 'cuidarmed-resumo.txt');
    } finally {
      if (mounted) {
        setState(() => _isExporting = false);
      }
    }
  }
}
