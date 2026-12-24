import 'package:flutter_test/flutter_test.dart';
import 'package:prayer_times_iq/data/local_prayer_timetable.dart';
import 'package:prayer_times_iq/data/prayer_time_format.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('loads 366 rows and exposes canonical 24-hour string values', () async {
    final timetable = await LocalPrayerTimetable.load();
    expect(timetable.entries, hasLength(366));
    expect(timetable.source['year'], isNull);
    expect(timetable.source['title'], LocalPrayerTimetable.sourceTitle);
    expect(timetable.forMonthDay(1, 1)!.prayerTimes, ['05:50', '07:13', '12:13', '14:50', '17:06', '18:28']);
  });
  test('retains February 29 row', () async {
    final row = (await LocalPrayerTimetable.load()).forMonthDay(2, 29)!;
    expect(row.fajr, '05:20');
    expect(row.sunrise, '06:36');
  });
  test('strictly validates canonical HH:mm', () {
    expect(PrayerTimeFormat.parse24Hour('00:00').hour, 0);
    expect(PrayerTimeFormat.parse24Hour('23:59').minute, 59);
    expect(() => PrayerTimeFormat.parse24Hour('24:00'), throwsFormatException);
    expect(() => PrayerTimeFormat.parse24Hour('12:60'), throwsFormatException);
    expect(() => PrayerTimeFormat.parse24Hour('2:05'), throwsFormatException);
    expect(() => PrayerTimeFormat.parse24Hour('11:00 PM'), throwsFormatException);
  });
  test('converts 24-hour storage to Arabic 12-hour UI and back losslessly', () {
    const values = ['00:00', '00:15', '11:00', '12:00', '12:01', '14:30', '23:00', '23:59'];
    const displays = ['12:00 ص', '12:15 ص', '11:00 ص', '12:00 م', '12:01 م', '02:30 م', '11:00 م', '11:59 م'];
    for (var i = 0; i < values.length; i++) {
      expect(PrayerTimeFormat.to12HourArabic(values[i]), displays[i]);
      final parts = displays[i].split(' ');
      expect(PrayerTimeFormat.from12HourArabic(parts[0], parts[1]), values[i]);
    }
  });
  test('accepts native 24-hour rows and rejects invalid values', () {
    final row = LocalPrayerTimetableEntry.from24HourRow([1, 1, '05:50', '07:13', '12:13', '14:50', '17:06', '18:28']);
    expect(row.isha, '18:28');
    expect(() => LocalPrayerTimetableEntry.from24HourRow([1, 1, '25:00', '07:13', '12:13', '14:50', '17:06', '18:28']), throwsFormatException);
  });
}
