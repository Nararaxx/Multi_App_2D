import 'package:intl/intl.dart';

class DateTimeUtils {
  static String formatTo12Hour(String timeString) {
    try {
      DateTime parsedTime = DateFormat("HH:mm:ss").parse(timeString);
      return DateFormat.jm().format(parsedTime);
    } catch (e) {
      return timeString;
    }
  }

  static Map<String, String> getCurrentMonthRange() {
    final now = DateTime.now();
    
    final fromDate = DateTime(now.year, now.month, 1);
    
    final toDate = DateTime(now.year, now.month + 1, 1);

    final formatter = DateFormat('yyyy-MM-dd');
    return {
      'fromDate': formatter.format(fromDate),
      'toDate': formatter.format(toDate),
    };
  }
}
