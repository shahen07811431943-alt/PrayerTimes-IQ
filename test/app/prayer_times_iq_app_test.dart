import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:prayer_times_iq/app/prayer_times_iq_app.dart';

Future<void> pumpAppFrame(WidgetTester tester) async {
  // Home has a continuously updating clock; avoid pumpAndSettle.
  await tester.pump(const Duration(milliseconds: 400));
  await tester.pump();
}

void main() {
  testWidgets('renders Arabic RTL home and five navigation tabs', (tester) async {
    await tester.pumpWidget(const PrayerTimesIqApp());
    await pumpAppFrame(tester);

    expect(find.textContaining('الوقت المتبقي لـ'), findsOneWidget);
    expect(find.text('الفجر'), findsOneWidget);
    // The final prayer row is below the initial viewport in the test device.
    await tester.scrollUntilVisible(
      find.text('العشاء'),
      180,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('العشاء'), findsOneWidget);

    for (final label in ['الرئيسية', 'الشهر', 'الأذكار', 'القبلة', 'الإعدادات']) {
      expect(find.text(label), findsOneWidget);
    }

    final directionality = tester.widget<Directionality>(
      find.byType(Directionality).first,
    );
    expect(directionality.textDirection, TextDirection.rtl);
  });

  testWidgets('bottom navigation opens prayer month, azkar, qibla and settings',
      (tester) async {
    await tester.pumpWidget(const PrayerTimesIqApp());
    await pumpAppFrame(tester);

    await tester.tap(find.text('الشهر'));
    await pumpAppFrame(tester);
    expect(find.text('جدول مواقيت الشهر'), findsOneWidget);
    expect(find.text('عرض الشهر • المواقيت الستة'), findsOneWidget);

    await tester.tap(find.text('الأذكار'));
    // Allow the bundled JSON assets to load before checking the screen.
    await tester.pump(const Duration(seconds: 1));
    await tester.pump();
    expect(find.text('الأذكار والأدعية'), findsOneWidget);
    // The first azkar card follows a large category list and may be below
    // the viewport; scroll it into view before asserting its content.
    final azkarScrollable = find.ancestor(
      of: find.text('الأذكار والأدعية'),
      matching: find.byType(Scrollable),
    );
    expect(azkarScrollable, findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('أذكار الصباح والمساء'),
      300,
      scrollable: azkarScrollable,
    );
    expect(find.text('أذكار الصباح والمساء'), findsOneWidget);

    await tester.tap(find.text('القبلة'));
    await pumpAppFrame(tester);
    expect(find.text('اتجاه القبلة'), findsOneWidget);
    expect(find.text('وجّه الجهاز نحو القبلة'), findsOneWidget);

    await tester.tap(find.text('الإعدادات'));
    await pumpAppFrame(tester);
    expect(find.text('إعدادات مواقيتي'), findsOneWidget);
    expect(find.text('إعدادات الأذان'), findsOneWidget);
  });
}
