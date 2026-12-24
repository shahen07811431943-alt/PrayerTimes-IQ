/// Strict parsing and presentation conversion for prayer-time values.
/// Storage/domain format: 24-hour HH:mm. UI format: 12-hour with Arabic AM/PM.
class PrayerTimeFormat {
  PrayerTimeFormat._();

  static final RegExp _pattern = RegExp(r'^([01][0-9]|2[0-3]):([0-5][0-9])$');

  static ({int hour, int minute}) parse24Hour(String value) {
    final match = _pattern.firstMatch(value);
    if (match == null) throw FormatException('Invalid 24-hour time; expected HH:mm: $value');
    return (hour: int.parse(match.group(1)!), minute: int.parse(match.group(2)!));
  }

  static String fromLegacyMinuteOfDay(int value) {
    if (value < 0 || value >= 1440) throw FormatException('Legacy minute-of-day outside 0..1439: $value');
    final hour = value ~/ 60;
    final minute = value % 60;
    return '${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}';
  }

  static String to12HourArabic(String value) {
    final parsed = parse24Hour(value);
    final isPm = parsed.hour >= 12;
    final hour12 = parsed.hour % 12 == 0 ? 12 : parsed.hour % 12;
    return '${hour12.toString().padLeft(2, '0')}:${parsed.minute.toString().padLeft(2, '0')} ${isPm ? 'م' : 'ص'}';
  }

  static String from12HourArabic(String value, String period) {
    final match = RegExp(r'^(0[1-9]|1[0-2]):([0-5][0-9])$').firstMatch(value);
    if (match == null || (period != 'ص' && period != 'م')) throw FormatException('Expected 12-hour HH:mm and ص or م');
    var hour = int.parse(match.group(1)!);
    final minute = int.parse(match.group(2)!);
    if (period == 'ص' && hour == 12) hour = 0;
    if (period == 'م' && hour != 12) hour += 12;
    return '${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}';
  }
}
