class HijriUtils {
  static final List<String> _monthNames = [
    'Muharram', 'Safar', "Rabi' al-Awwal", "Rabi' al-Thani",
    'Jumada al-Awwal', 'Jumada al-Thani', 'Rajab', "Sha'ban",
    'Ramadan', 'Shawwal', "Dhu al-Qi'dah", 'Dhu al-Hijjah',
  ];

  static final List<String> _dayNames = [
    'Yawm al-Ahad', 'Yawm al-Ithnayn', 'Yawm al-Thulatha', "Yawm al-Arba'a",
    'Yawm al-Khamis', "Yawm al-Jumu'ah", 'Yawm al-Sabt',
  ];

  static String getHijriDate(DateTime date) {
    final (year, month, day) = _toHijri(date);
    final monthName = _monthNames[month - 1];
    return '$day $monthName $year';
  }

  static String getHijriMonthName(int month) {
    if (month < 1 || month > 12) return '';
    return _monthNames[month - 1];
  }

  static String getHijriDayName(int day) {
    if (day < 1 || day > 7) return '';
    return _dayNames[(day + 1) % 7];
  }

  static bool isRamadan(DateTime date) {
    final (_, month, _) = _toHijri(date);
    return month == 9;
  }

  static int getRamadanDay(DateTime date) {
    final (_, month, day) = _toHijri(date);
    return month == 9 ? day : 0;
  }

  static (int year, int month, int day) _toHijri(DateTime date) {
    int y = date.year;
    int m = date.month;
    int d = date.day;

    int jdn = (1461 * (y + 4800 + (m - 14) ~/ 12)) ~/ 4 +
        (367 * (m - 2 - 12 * ((m - 14) ~/ 12))) ~/ 12 -
        (3 * ((y + 4900 + (m - 14) ~/ 12) ~/ 100)) ~/ 4 + d - 32075;

    int h = jdn - 1948440;
    int cycle = h ~/ 10631;
    int days = h % 10631;

    int yearInCycle = 0;
    int remainingDays = days;

    for (int i = 0; i < 30; i++) {
      int yearDays = _isLeapYear(i + 1) ? 355 : 354;
      if (remainingDays < yearDays) break;
      remainingDays -= yearDays;
      yearInCycle++;
    }

    int hijriYear = cycle * 30 + yearInCycle + 1;
    int hijriDay = remainingDays + 1;
    int hijriMonth = 1;

    for (int i = 1; i <= 12; i++) {
      int monthDays = _isLeapYear(yearInCycle + 1) && i == 12 ? 30 : (i % 2 == 1 ? 30 : 29);
      if (hijriDay <= monthDays) {
        hijriMonth = i;
        break;
      }
      hijriDay -= monthDays;
    }

    return (hijriYear, hijriMonth, hijriDay);
  }

  static bool _isLeapYear(int yearInCycle) {
    return [2, 5, 7, 10, 13, 16, 18, 21, 24, 26, 29].contains(yearInCycle);
  }
}
