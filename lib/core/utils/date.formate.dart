import 'package:intl/intl.dart';

class AppDateUtils {
  AppDateUtils._();

  static String formatDate(String isoDate, {String format = 'dd/MM/yyyy'}) {
    try {
      final DateTime dateTime = DateTime.parse(isoDate).toLocal();
      return DateFormat(format).format(dateTime);
    } catch (e) {
      return '';
    }
  }

  static String formatFromDateTime(
    DateTime dateTime, {
    String format = 'dd/MM/yyyy',
  }) {
    return DateFormat(format).format(dateTime);
  }
}
