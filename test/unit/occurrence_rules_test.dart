import 'package:cuidar_med/core/result/result.dart';
import 'package:cuidar_med/features/occurrence/domain/repositories/occurrence_repository.dart';
import 'package:cuidar_med/features/occurrence/domain/use_cases/register_occurrence.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockOccurrenceRepository extends Mock implements OccurrenceRepository {}

void main() {
  test('rejects a future actual time', () async {
    final repository = MockOccurrenceRepository();
    final result = await RegisterOccurrence(repository)(
      occurrenceId: 'occurrence',
      status: 'administered',
      actualAt: DateTime.now().add(const Duration(days: 1)),
    );

    expect(result, isA<ErrorResult<void>>());
  });

  test('requires a reason for correction', () async {
    final repository = MockOccurrenceRepository();
    final result = await RegisterOccurrence(repository)(
      occurrenceId: 'occurrence',
      status: 'postponed',
      actualAt: DateTime.now(),
      correction: true,
    );

    expect(result, isA<ErrorResult<void>>());
  });
}
