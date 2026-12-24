import 'package:flutter_test/flutter_test.dart';
import 'package:prayer_times_iq/data/local_prayer_timetable.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('loads all 366 entries and keeps source metadata/year unspecified', () async {
    final timetable = await LocalPrayerTimetable.load();
    expect(timetable.entries, hasLength(366));
    expect(timetable.source['year'], isNull);
    expect(timetable.source['title'], LocalPrayerTimetable.sourceTitle);
    expect(timetable.forMonthDay(1, 1)?.fajr, '05:50');
    expect(timetable.forMonthDay(1, 1)?.sunrise, '07:13');
    expect(timetable.forMonthDay(1, 1)?.dhuhr, '12:13');
    expect(timetable.forMonthDay(1, 1)?.asr, '14:50');
    expect(timetable.forMonthDay(1, 1)?.maghrib, '17:06');
    expect(timetable.forMonthDay(1, 1)?.isha, '18:28');
  });

  test('has February 29 row from the supplied 366-day calendar', () async {
    final timetable = await LocalPrayerTimetable.load();
    expect(timetable.forMonthDay(2, 29)?.fajr, '05:20');
    expect(timetable.forMonthDay(2, 29)?.sunrise, '06:36');
  });

  test('rejects malformed time values and invalid month/day', () {
    expect(
      () => LocalPrayerTimetableEntry.fromCompactRow([1, 1, 1440, 433, 733, 890, 1026, 1108]),
      throwsFormatException,
    );
    expect(
      () => LocalPrayerTimetableEntry.fromCompactRow([2, 30, 320, 396, 744, 938, 1084, 1159]),
      throwsFormatException,
    );
  });
}
