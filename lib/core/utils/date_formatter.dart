import 'package:intl/intl.dart';

abstract class DateFormatter {
  static String short(DateTime date) {
    return DateFormat('dd MMM yyyy', 'pt_BR').format(date).replaceAll('.', '');
  }

  static String shortWithTime(DateTime date) {
    return DateFormat('dd MMM yyyy HH:mm', 'pt_BR')
        .format(date)
        .replaceAll('.', '');
  }

  static String agenda(DateTime date) {
    return DateFormat('EEE, dd MMM yyyy', 'pt_BR')
        .format(date)
        .replaceAll('.', '');
  }

  static String dayMonth(DateTime date) {
    try {
      return DateFormat('dd MMM', 'pt_BR').format(date).replaceAll('.', '');
    } on Object {
      const months = [
        'jan',
        'fev',
        'mar',
        'abr',
        'mai',
        'jun',
        'jul',
        'ago',
        'set',
        'out',
        'nov',
        'dez',
      ];
      final day = date.day.toString().padLeft(2, '0');
      return '$day ${months[date.month - 1]}';
    }
  }
}
