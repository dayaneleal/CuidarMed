import 'package:cuidar_med/features/history/presentation/controllers/history_controller.dart';
import 'package:cuidar_med/features/history/presentation/pages/history_page.dart';
import 'package:cuidar_med/features/history/domain/repositories/history_repository.dart';
import 'package:cuidar_med/features/history/domain/entities/history_entry.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:provider/provider.dart';

class MockHistoryRepository extends Mock implements HistoryRepository {}

void main() {
  testWidgets('keeps history filter labels on one line', (tester) async {
    final repository = MockHistoryRepository();
    when(() => repository.list(kind: any(named: 'kind')))
        .thenAnswer((_) async => <HistoryEntry>[]);
    final controller = HistoryController(repository);

    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: controller,
        child: const MaterialApp(home: HistoryPage()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byKey(const ValueKey('history-filter-Todas')), findsOneWidget);
    expect(find.byKey(const ValueKey('history-filter-Ajuste')), findsOneWidget);
    expect(
      find.byKey(const ValueKey('history-filter-Inclusão')),
      findsOneWidget,
    );
    expect(
      find.byKey(const ValueKey('history-filter-Suspensão')),
      findsOneWidget,
    );
    expect(find.text('Todas'), findsOneWidget);
    expect(find.text('Ajuste'), findsOneWidget);
    expect(find.text('Inclusão'), findsOneWidget);
    expect(find.text('Suspensão'), findsOneWidget);
    expect(find.byType(ChoiceChip), findsNothing);
  });
}
