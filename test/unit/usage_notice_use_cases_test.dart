import 'package:cuidar_med/core/result/result.dart';
import 'package:cuidar_med/features/onboarding/domain/repositories/app_settings_repository.dart';
import 'package:cuidar_med/features/onboarding/domain/use_cases/accept_usage_notice.dart';
import 'package:cuidar_med/features/onboarding/domain/use_cases/load_usage_notice.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockAppSettingsRepository extends Mock implements AppSettingsRepository {}

void main() {
  test('loads acceptance from local settings', () async {
    final repository = MockAppSettingsRepository();
    when(() => repository.read(LoadUsageNotice.key))
        .thenAnswer((_) async => 'true');

    final result = await LoadUsageNotice(repository)();

    expect(result, isA<Success<bool>>());
    expect((result as Success<bool>).value, isTrue);
  });

  test('stores acceptance in local settings', () async {
    final repository = MockAppSettingsRepository();
    when(
      () => repository.write(LoadUsageNotice.key, 'true'),
    ).thenAnswer((_) async {});

    final result = await AcceptUsageNotice(repository)();

    expect(result, isA<Success<void>>());
    verify(
      () => repository.write(LoadUsageNotice.key, 'true'),
    ).called(1);
  });
}
