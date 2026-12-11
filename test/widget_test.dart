import 'package:cuidar_med/features/onboarding/domain/repositories/app_settings_repository.dart';
import 'package:cuidar_med/features/onboarding/domain/use_cases/accept_usage_notice.dart';
import 'package:cuidar_med/features/onboarding/domain/use_cases/load_usage_notice.dart';
import 'package:cuidar_med/features/onboarding/presentation/controllers/usage_notice_controller.dart';
import 'package:cuidar_med/features/onboarding/presentation/pages/usage_notice_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:mocktail/mocktail.dart';
import 'package:provider/provider.dart';

class MockAppSettingsRepository extends Mock implements AppSettingsRepository {}

void main() {
  setUpAll(() async {
    await initializeDateFormatting('pt_BR');
  });

  testWidgets('shows the non-clinical notice on first access', (tester) async {
    final repository = MockAppSettingsRepository();
    when(() => repository.read(LoadUsageNotice.key))
        .thenAnswer((_) async => null);

    final controller = UsageNoticeController(
      loadUsageNotice: LoadUsageNotice(repository),
      acceptUsageNotice: AcceptUsageNotice(repository),
    );

    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: controller,
        child: const MaterialApp(home: UsageNoticePage()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Bem-vindo ao CuidarMed'), findsOneWidget);
    expect(find.textContaining('Não realiza diagnósticos'), findsOneWidget);
    expect(
        find.text('Os dados ficam somente neste dispositivo.'), findsOneWidget);
  });
}
