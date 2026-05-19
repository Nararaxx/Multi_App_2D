import 'package:intl/intl.dart';

class DateTimeUtils {
  static String formatToDatabaseStyle(String inputDateTime) {
    if (inputDateTime.isEmpty) return '';
    
    try {
      DateFormat inputFormat = DateFormat('dd/MM/yyyy hh:mm a');
      DateTime parsedDate = inputFormat.parse(inputDateTime);
      DateFormat outputFormat = DateFormat('yyyy-MM-dd HH:mm:ss');
      return outputFormat.format(parsedDate);
    } catch (e) {
      return ''; 
    }
  }

  static String convertDateFormat(String inputDate) {
    try {
      DateTime parsedDate = DateTime.parse(inputDate);
      return DateFormat('d MMMM, y').format(parsedDate);
    } catch (e) {
      return inputDate;
    }
  }

  static String formatTo12Hour(String timeString) {
    try {
      DateTime parsedTime = DateTime.parse(timeString);
      return DateFormat.jm().format(parsedTime);
    } catch (e) {
      try {
        DateTime parsedTime = DateFormat("HH:mm:ss").parse(timeString);
        return DateFormat.jm().format(parsedTime);
      } catch (_) {
        return timeString;
      }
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
