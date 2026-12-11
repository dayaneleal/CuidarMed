import 'dart:convert';

import 'package:drift/drift.dart';

import '../../../settings/data/database/app_database.dart';
import '../../domain/entities/history_entry.dart';
import '../../domain/repositories/history_repository.dart';

class HistoryRepositoryImpl implements HistoryRepository {
  const HistoryRepositoryImpl(this._database);

  final AppDatabase _database;

  @override
  Future<List<HistoryEntry>> list({String? kind}) async {
    final entries = <HistoryEntry>[];
    final events = await (_database.select(_database.recordEvents)
          ..orderBy([(row) => OrderingTerm.desc(row.recordedAt)]))
        .get();
    for (final event in events) {
      final entry = _eventToEntry(event);
      if (kind == null || kind == 'Todas' || entry.kind == kind) {
        entries.add(entry);
      }
    }
    final changes = await (_database.select(_database.pharmacotherapyChanges)
          ..orderBy([(row) => OrderingTerm.desc(row.recordedAt)]))
        .get();
    for (final change in changes) {
      final entry = _changeToEntry(change);
      if (kind == null || kind == 'Todas' || entry.kind == kind) {
        entries.add(entry);
      }
    }
    entries.sort((left, right) => right.recordedAt.compareTo(left.recordedAt));
    return entries;
  }

  HistoryEntry _eventToEntry(RecordEventRow event) {
    final payload = jsonDecode(event.payload) as Map<String, dynamic>;
    final status = payload['status'] as String?;
    return HistoryEntry(
      id: event.id,
      kind: event.eventType == 'occurrenceCorrected' ? 'Correção' : 'Registro',
      title: event.eventType == 'occurrenceCorrected'
          ? 'Correção registrada'
          : 'Administração registrada',
      description: status == null
          ? 'Registro de ocorrência.'
          : 'Resultado registrado: ${_statusLabel(status)}.',
      recordedAt: event.recordedAt,
      actor: event.actorLabel,
    );
  }

  HistoryEntry _changeToEntry(PharmacotherapyChangeRow change) {
    final kind = _changeKind(change.changeType);
    return HistoryEntry(
      id: change.id,
      kind: kind,
      title: _changeTitle(change.changeType),
      description: change.afterSnapshot,
      recordedAt: change.recordedAt,
      actor: change.actorLabel,
    );
  }

  String _changeKind(String type) {
    switch (type) {
      case 'created':
      case 'activated':
      case 'scheduleAdded':
        return 'Inclusão';
      case 'deactivated':
      case 'scheduleRemoved':
        return 'Suspensão';
      default:
        return 'Ajuste';
    }
  }

  String _changeTitle(String type) {
    switch (type) {
      case 'created':
        return 'Medicamento incluído';
      case 'deactivated':
        return 'Medicamento suspenso';
      case 'activated':
        return 'Medicamento reativado';
      case 'scheduleChanged':
        return 'Programação ajustada';
      case 'scheduleRemoved':
        return 'Programação removida';
      default:
        return 'Alteração registrada';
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
        return status;
    }
  }
}
