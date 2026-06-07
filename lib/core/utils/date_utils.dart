import 'package:intl/intl.dart';

class DateFormatUtils {
  static String formatPrayerTime(DateTime time) {
    return DateFormat('h:mm a').format(time);
  }

  static String formatDayMonth(DateTime date) {
    return DateFormat('d MMM').format(date);
  }

  static String formatFullDate(DateTime date) {
    return DateFormat('EEEE, MMMM d, yyyy').format(date);
  }

  static bool isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }
}
