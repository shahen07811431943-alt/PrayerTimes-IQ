import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';

/// Prayer times are stored as integer minutes since local midnight.
/// 24-hour HH:mm strings are presentation-only getters.
class LocalPrayerTimetableEntry {
  const LocalPrayerTimetableEntry({
    required this.month,
    required this.day,
    required this.fajrMinutes,
    required this.sunriseMinutes,
    required this.dhuhrMinutes,
    required this.asrMinutes,
    required this.maghribMinutes,
    required this.ishaMinutes,
  });

  final int month;
  final int day;
  final int fajrMinutes;
  final int sunriseMinutes;
  final int dhuhrMinutes;
  final int asrMinutes;
  final int maghribMinutes;
  final int ishaMinutes;

  String get fajr => format24Hour(fajrMinutes);
  String get sunrise => format24Hour(sunriseMinutes);
  String get dhuhr => format24Hour(dhuhrMinutes);
  String get asr => format24Hour(asrMinutes);
  String get maghrib => format24Hour(maghribMinutes);
  String get isha => format24Hour(ishaMinutes);

  List<int> get prayerMinutes => [
        fajrMinutes, sunriseMinutes, dhuhrMinutes,
        asrMinutes, maghribMinutes, ishaMinutes,
      ];

  factory LocalPrayerTimetableEntry.fromCompactRow(List<dynamic> row) {
    if (row.length != 8 || row.any((value) => value is! int)) {
      throw const FormatException(
        'Expected compact row [month, day, six minute values]',
      );
    }
    final values = row.cast<int>();
    final entry = LocalPrayerTimetableEntry(
      month: values[0], day: values[1],
      fajrMinutes: values[2], sunriseMinutes: values[3],
      dhuhrMinutes: values[4], asrMinutes: values[5],
      maghribMinutes: values[6], ishaMinutes: values[7],
    );
    entry.validate();
    return entry;
  }

  void validate() {
    final date = DateTime(2000, month, day);
    if (date.month != month || date.day != day) {
      throw FormatException('Invalid month/day: $month/$day');
    }
    for (final minute in prayerMinutes) {
      if (minute < 0 || minute >= 1440) {
        throw FormatException('Minute-of-day outside 0..1439: $minute');
      }
    }
  }

  /// Format a minute-of-day as 24-hour HH:mm without changing stored data.
  static String format24Hour(int minuteOfDay) {
    if (minuteOfDay < 0 || minuteOfDay >= 1440) {
      throw FormatException('Minute-of-day outside 0..1439: $minuteOfDay');
    }
    final hour = minuteOfDay ~/ 60;
    final minute = minuteOfDay % 60;
    return '${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}';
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
