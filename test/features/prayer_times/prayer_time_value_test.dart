import 'package:flutter_test/flutter_test.dart';
import 'package:prayer_times_iq/features/prayer_times/domain/prayer_time_value.dart';

void main() {
  group('PrayerTimeValue', () {
    test('accepts canonical 24-hour values', () {
      for (final value in ['00:00', '05:50', '12:00', '14:30', '23:59']) {
        expect(PrayerTimeValue.parse(value).value, value);
      }
    });
    test('rejects malformed and out-of-range values', () {
      for (final value in ['5:50', '24:00', '12:60', '11:00 PM', '']) {
        expect(() => PrayerTimeValue.parse(value), throwsFormatException);
      }
    });
  });
}
