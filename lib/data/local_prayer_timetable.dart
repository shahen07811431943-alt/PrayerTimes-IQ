import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';

import 'prayer_time_format.dart';

/// A timetable row. Canonical time values are 24-hour HH:mm strings.
class LocalPrayerTimetableEntry {
  const LocalPrayerTimetableEntry({
    required this.month,
    required this.day,
    required this.fajr,
    required this.sunrise,
    required this.dhuhr,
    required this.asr,
    required this.maghrib,
    required this.isha,
  });

  final int month;
  final int day;
  final String fajr;
  final String sunrise;
  final String dhuhr;
  final String asr;
  final String maghrib;
  final String isha;

  List<String> get prayerTimes => [fajr, sunrise, dhuhr, asr, maghrib, isha];

  /// Backward-compatible reader for the currently compact legacy asset.
  /// Converts minute integers immediately to canonical HH:mm strings.
  factory LocalPrayerTimetableEntry.fromCompactRow(List<dynamic> row) {
    if (row.length != 8 || row.any((value) => value is! int)) {
      throw const FormatException(
        'Expected legacy row [month, day, six minute-of-day values]',
      );
    }
    final values = row.cast<int>();
    final entry = LocalPrayerTimetableEntry(
      month: values[0],
      day: values[1],
      fajr: PrayerTimeFormat.fromLegacyMinuteOfDay(values[2]),
      sunrise: PrayerTimeFormat.fromLegacyMinuteOfDay(values[3]),
      dhuhr: PrayerTimeFormat.fromLegacyMinuteOfDay(values[4]),
      asr: PrayerTimeFormat.fromLegacyMinuteOfDay(values[5]),
      maghrib: PrayerTimeFormat.fromLegacyMinuteOfDay(values[6]),
      isha: PrayerTimeFormat.fromLegacyMinuteOfDay(values[7]),
    );
    entry.validate();
    return entry;
  }

  /// Native 24-hour JSON row: [month, day, fajr, sunrise, dhuhr, asr, maghrib, isha].
  factory LocalPrayerTimetableEntry.from24HourRow(List<dynamic> row) {
    if (row.length != 8 || row[0] is! int || row[1] is! int ||
        row.skip(2).any((value) => value is! String)) {
      throw const FormatException('Expected row with month/day and six HH:mm strings');
    }
    final entry = LocalPrayerTimetableEntry(
      month: row[0] as int,
      day: row[1] as int,
      fajr: row[2] as String,
      sunrise: row[3] as String,
      dhuhr: row[4] as String,
      asr: row[5] as String,
      maghrib: row[6] as String,
      isha: row[7] as String,
    );
    entry.validate();
    return entry;
  }

  void validate() {
    final date = DateTime(2000, month, day);
    if (date.month != month || date.day != day) {
      throw FormatException('Invalid month/day: $month/$day');
    }
    for (final time in prayerTimes) {
      PrayerTimeFormat.parse24Hour(time);
    }
  }
}

/// Offline local reference timetable; not a calibrated prayer-time engine.
class LocalPrayerTimetable {
  LocalPrayerTimetable._({
    required this.source,
    required List<LocalPrayerTimetableEntry> entries,
  })  : entries = List.unmodifiable(entries),
        _byMonthDay = Map.unmodifiable({
          for (final entry in entries) _key(entry.month, entry.day): entry,
        });

  static const assetPath = 'assets/quraj_prayer_times_366.json.gz.b64';
  static const sourceTitle = 'مواقيت الصلاة لمنطقة قراچ';

  final Map<String, dynamic> source;
  final List<LocalPrayerTimetableEntry> entries;
  final Map<String, LocalPrayerTimetableEntry> _byMonthDay;

  LocalPrayerTimetableEntry? forMonthDay(int month, int day) =>
      _byMonthDay[_key(month, day)];

  factory LocalPrayerTimetable.fromJson(Map<String, dynamic> json) {
    if (json['schemaVersion'] != 1) {
      throw const FormatException('Unsupported timetable schemaVersion');
    }
    final source = json['source'];
    final rawRecords = json['records'];
    if (source is! Map<String, dynamic> || rawRecords is! List) {
      throw const FormatException('Missing source metadata or records');
    }
    final entries = rawRecords.map((raw) {
      if (raw is! List) throw const FormatException('Record must be compact array');
      final hasStrings = raw.length == 8 && raw.skip(2).every((value) => value is String);
      return hasStrings
          ? LocalPrayerTimetableEntry.from24HourRow(raw)
          : LocalPrayerTimetableEntry.fromCompactRow(raw);
    }).toList();

    final keys = entries.map((entry) => _key(entry.month, entry.day)).toSet();
    if (keys.length != entries.length) {
      throw const FormatException('Duplicate month/day rows');
    }
    if (entries.length != 366) {
      throw FormatException('Expected 366 records, found ${entries.length}');
    }
    for (var month = 1; month <= 12; month++) {
      final expectedDays = DateTime(2000, month + 1, 0).day;
      for (var day = 1; day <= expectedDays; day++) {
        if (!keys.contains(_key(month, day))) {
          throw FormatException('Missing row $month/$day');
        }
      }
    }
    return LocalPrayerTimetable._(
      source: Map<String, dynamic>.from(source),
      entries: entries,
    );
  }

  static Future<LocalPrayerTimetable> load({AssetBundle? bundle}) async {
    final encoded = await (bundle ?? rootBundle).loadString(assetPath);
    final compressed = base64Decode(encoded.trim());
    final decodedBytes = gzip.decode(compressed);
    final json = jsonDecode(utf8.decode(decodedBytes));
    if (json is! Map<String, dynamic>) {
      throw const FormatException('Dataset root must be a JSON object');
    }
    return LocalPrayerTimetable.fromJson(json);
  }

  static String _key(int month, int day) => '$month-$day';
}
