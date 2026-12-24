import 'package:sqflite/sqflite.dart';

import 'local_prayer_timetable.dart';
import 'prayer_time_format.dart';

/// Local-first SQLite store. Prayer times remain canonical 24-hour HH:mm text.
class AppDatabase {
  AppDatabase._(this.database);

  final Database database;
  static const version = 1;
  static const prayerTimesTable = 'prayer_times_cache';
  static const locationsTable = 'saved_locations';
  static const alarmsTable = 'alarm_preferences';

  static Future<AppDatabase> open() async {
    final db = await openDatabase(
      'prayer_times_iq.db',
      version: version,
      onCreate: (db, _) async {
        await db.execute('''
          CREATE TABLE $locationsTable (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            label TEXT NOT NULL,
            latitude REAL,
            longitude REAL,
            timezone_id TEXT NOT NULL,
            is_selected INTEGER NOT NULL DEFAULT 0 CHECK (is_selected IN (0, 1))
          )
        ''');
        await db.execute('''
          CREATE TABLE $prayerTimesTable (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            location_id INTEGER NOT NULL,
            local_date TEXT NOT NULL,
            source_id TEXT NOT NULL,
            fajr TEXT NOT NULL CHECK (length(fajr)=5 AND fajr GLOB '[0-2][0-9]:[0-5][0-9]' AND substr(fajr,1,2) <= '23'),
            sunrise TEXT NOT NULL CHECK (length(sunrise)=5 AND sunrise GLOB '[0-2][0-9]:[0-5][0-9]' AND substr(sunrise,1,2) <= '23'),
            dhuhr TEXT NOT NULL CHECK (length(dhuhr)=5 AND dhuhr GLOB '[0-2][0-9]:[0-5][0-9]' AND substr(dhuhr,1,2) <= '23'),
            asr TEXT NOT NULL CHECK (length(asr)=5 AND asr GLOB '[0-2][0-9]:[0-5][0-9]' AND substr(asr,1,2) <= '23'),
            maghrib TEXT NOT NULL CHECK (length(maghrib)=5 AND maghrib GLOB '[0-2][0-9]:[0-5][0-9]' AND substr(maghrib,1,2) <= '23'),
            isha TEXT NOT NULL CHECK (length(isha)=5 AND isha GLOB '[0-2][0-9]:[0-5][0-9]' AND substr(isha,1,2) <= '23'),
            FOREIGN KEY(location_id) REFERENCES $locationsTable(id),
            UNIQUE(location_id, local_date, source_id)
          )
        ''');
        await db.execute('''
          CREATE TABLE $alarmsTable (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            location_id INTEGER NOT NULL,
            prayer_key TEXT NOT NULL CHECK (prayer_key IN ('fajr','sunrise','dhuhr','asr','maghrib','isha')),
            enabled INTEGER NOT NULL DEFAULT 0 CHECK (enabled IN (0,1)),
            lead_minutes INTEGER NOT NULL DEFAULT 0 CHECK (lead_minutes BETWEEN 0 AND 180),
            sound_key TEXT NOT NULL DEFAULT 'silent',
            FOREIGN KEY(location_id) REFERENCES $locationsTable(id),
            UNIQUE(location_id, prayer_key)
          )
        ''');
        await db.execute('CREATE INDEX idx_prayer_times_date ON $prayerTimesTable(local_date)');
      },
    );
    return AppDatabase._(db);
  }

  Future<int> saveTimetableEntry({
    required int locationId,
    required String localDate,
    required String sourceId,
    required LocalPrayerTimetableEntry entry,
  }) async {
    entry.validate();
    for (final time in entry.prayerTimes) {
      PrayerTimeFormat.parse24Hour(time);
    }
    return database.insert(
      prayerTimesTable,
      {
        'location_id': locationId,
        'local_date': localDate,
        'source_id': sourceId,
        'fajr': entry.fajr,
        'sunrise': entry.sunrise,
        'dhuhr': entry.dhuhr,
        'asr': entry.asr,
        'maghrib': entry.maghrib,
        'isha': entry.isha,
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<Map<String, Object?>?> getTimetableForDate({
    required int locationId,
    required String localDate,
    required String sourceId,
  }) async {
    final rows = await database.query(
      prayerTimesTable,
      where: 'location_id = ? AND local_date = ? AND source_id = ?',
      whereArgs: [locationId, localDate, sourceId],
      limit: 1,
    );
    return rows.isEmpty ? null : rows.first;
  }

  Future<void> close() => database.close();
}
