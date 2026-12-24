import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:prayer_times_iq/data/app_database.dart';
import 'package:prayer_times_iq/data/local_prayer_timetable.dart';

void main() {
  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  test('SQLite stores canonical HH:mm values and retrieves by date/source', () async {
    await databaseFactory.deleteDatabase('prayer_times_iq.db');
    final store = await AppDatabase.open();
    final locationId = await store.database.insert('saved_locations', {
      'label': 'اختبار محلي',
      'timezone_id': 'Asia/Baghdad',
      'is_selected': 1,
    });
    final entry = LocalPrayerTimetableEntry.from24HourRow([
      1, 1, '05:50', '07:13', '12:13', '14:50', '17:06', '18:28',
    ]);
    await store.saveTimetableEntry(
      locationId: locationId,
      localDate: '2026-01-01',
      sourceId: 'quraj-pdf-v1',
      entry: entry,
    );
    final row = await store.getTimetableForDate(
      locationId: locationId,
      localDate: '2026-01-01',
      sourceId: 'quraj-pdf-v1',
    );
    expect(row!['fajr'], '05:50');
    expect(row['asr'], '14:50');
    expect(row['isha'], '18:28');
    expect(row['fajr'], isA<String>());
    await store.close();
  });

  test('invalid time is rejected before writing to SQLite', () async {
    final store = await AppDatabase.open();
    final locationId = await store.database.insert('saved_locations', {
      'label': 'اختبار',
      'timezone_id': 'Asia/Baghdad',
    });
    final bad = LocalPrayerTimetableEntry(
      month: 1, day: 1, fajr: '24:00', sunrise: '07:00',
      dhuhr: '12:00', asr: '15:00', maghrib: '18:00', isha: '19:00',
    );
    expect(
      () => store.saveTimetableEntry(
        locationId: locationId,
        localDate: '2026-01-01',
        sourceId: 'invalid',
        entry: bad,
      ),
      throwsFormatException,
    );
    await store.close();
  });
}
