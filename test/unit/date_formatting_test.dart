import 'package:flutter_test/flutter_test.dart';
import 'package:cuidar_med/core/utils/date_formatter.dart';
import 'package:intl/date_symbol_data_local.dart';

void main() {
  test('formats dates in Brazilian Portuguese after initialization', () async {
    await initializeDateFormatting('pt_BR');

    final formatted = DateFormatter.short(DateTime(2026, 12, 10));

    expect(formatted, '10 dez 2026');
  });
}
