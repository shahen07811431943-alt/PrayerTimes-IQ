import 'package:flutter_test/flutter_test.dart';
import 'package:prayer_times_iq/data/local_prayer_timetable.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('loads 366 rows and stores times as integer minute-of-day', () async {
    final timetable = await LocalPrayerTimetable.load();
    expect(timetable.entries, hasLength(366));
    expect(timetable.source['year'], isNull);
    expect(timetable.source['title'], LocalPrayerTimetable.sourceTitle);

    final row = timetable.forMonthDay(1, 1)!;
    expect(row.fajrMinutes, 350);
    expect(row.sunriseMinutes, 433);
    expect(row.dhuhrMinutes, 733);
    expect(row.asrMinutes, 890);
    expect(row.maghribMinutes, 1026);
    expect(row.ishaMinutes, 1108);
    expect(row.fajr, '05:50');
    expect(row.dhuhr, '12:13');
    expect(row.asr, '14:50');
    expect(row.maghrib, '17:06');
    expect(row.isha, '18:28');
  });

  test('retains the source February 29 row', () async {
    final row = (await LocalPrayerTimetable.load()).forMonthDay(2, 29)!;
    expect(row.fajrMinutes, 320);
    expect(row.sunriseMinutes, 396);
    expect(row.fajr, '05:20');
    expect(row.sunrise, '06:36');
  });

  test('formats 24-hour HH:mm and rejects invalid minute values', () {
    expect(LocalPrayerTimetableEntry.format24Hour(0), '00:00');
    expect(LocalPrayerTimetableEntry.format24Hour(733), '12:13');
    expect(LocalPrayerTimetableEntry.format24Hour(1439), '23:59');
    expect(() => LocalPrayerTimetableEntry.format24Hour(1440), throwsFormatException);
    expect(() => LocalPrayerTimetableEntry.format24Hour(-1), throwsFormatException);
  });

  test('rejects invalid time values and month/day', () {
    expect(
      () => LocalPrayerTimetableEntry.fromCompactRow(
        [1, 1, 1440, 433, 733, 890, 1026, 1108],
      ),
      throwsFormatException,
    );
    expect(
      () => LocalPrayerTimetableEntry.fromCompactRow(
        [2, 30, 320, 396, 744, 938, 1084, 1159],
      ),
      throwsFormatException,
    );
  });
}
