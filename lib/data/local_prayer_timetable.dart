import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';

/// Source-attributed month/day timetable row. The source does not name a
/// Gregorian year, timezone, coordinates, or calculation method.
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

  factory LocalPrayerTimetableEntry.fromCompactRow(List<dynamic> row) {
    if (row.length != 8 || row.any((value) => value is! int)) {
      throw const FormatException('Expected compact row [month, day, six minute values]');
    }
    final values = row.cast<int>();
    final entry = LocalPrayerTimetableEntry(
      month: values[0],
      day: values[1],
      fajr: _formatMinute(values[2]),
      sunrise: _formatMinute(values[3]),
      dhuhr: _formatMinute(values[4]),
      asr: _formatMinute(values[5]),
      maghrib: _formatMinute(values[6]),
      isha: _formatMinute(values[7]),
    );
    entry.validate();
    return entry;
  }

  void validate() {
    final date = DateTime(2000, month, day);
    if (date.month != month || date.day != day) {
      throw FormatException('Invalid month/day: $month/$day');
    }
    for (final value in [fajr, sunrise, dhuhr, asr, maghrib, isha]) {
      final parts = value.split(':');
      final hour = int.parse(parts[0]);
      final minute = int.parse(parts[1]);
      if (hour > 23 || minute > 59) {
        throw FormatException('Invalid timetable time: $value');
      }
    }
  }

  static String _formatMinute(int minuteOfDay) {
    if (minuteOfDay < 0 || minuteOfDay >= 1440) {
      throw FormatException('Minute-of-day outside 0..1439: $minuteOfDay');
    }
    final hour = minuteOfDay ~/ 60;
    final minute = minuteOfDay % 60;
    return '${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}';
  }
}

/// Offline source table lookup. Treat values as a local reference timetable,
/// not a year-specific or scientifically calibrated prediction.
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
      return LocalPrayerTimetableEntry.fromCompactRow(raw);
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
