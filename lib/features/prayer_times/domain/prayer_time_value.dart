/// Canonical prayer-time value: strict 24-hour HH:mm text.
class PrayerTimeValue {
  PrayerTimeValue._(this.value);
  final String value;

  static PrayerTimeValue parse(String input) {
    final match = RegExp(r'^(\d{2}):(\d{2})$').firstMatch(input);
    if (match == null) throw FormatException('Expected HH:mm 24-hour time', input);
    final hour = int.parse(match.group(1)!);
    final minute = int.parse(match.group(2)!);
    if (hour > 23 || minute > 59) {
      throw FormatException('Time out of range (00:00–23:59)', input);
    }
    return PrayerTimeValue._(input);
  }

  @override
  String toString() => value;
  @override
  bool operator ==(Object other) => other is PrayerTimeValue && other.value == value;
  @override
  int get hashCode => value.hashCode;
}
