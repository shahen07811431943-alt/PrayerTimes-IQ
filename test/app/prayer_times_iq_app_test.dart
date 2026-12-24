import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:prayer_times_iq/app/prayer_times_iq_app.dart';

void main() {
  testWidgets('starts in Arabic RTL and clearly marks foundation status',
      (tester) async {
    await tester.pumpWidget(const PrayerTimesIqApp());
    await tester.pumpAndSettle();

    expect(find.text('مواقيت الصلاة — PrayerTimes-IQ'), findsOneWidget);
    expect(find.text('مواقيت الصلاة اليومية'), findsOneWidget);
    expect(find.text('الفجر'), findsOneWidget);
    expect(find.text('العشاء'), findsOneWidget);

    final directionality = tester.widget<Directionality>(
      find.byType(Directionality).first,
    );
    expect(directionality.textDirection, TextDirection.rtl);
  });
}
