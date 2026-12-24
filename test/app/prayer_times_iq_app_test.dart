import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:prayer_times_iq/app/prayer_times_iq_app.dart';

Future<void> pumpAppFrame(WidgetTester tester) async {
  // Home owns a one-second clock timer, so pumpAndSettle never settles.
  // Advance enough virtual time for route/navigation animations instead.
  await tester.pump(const Duration(milliseconds: 400));
  await tester.pump();
}

void main() {
  testWidgets('renders Arabic RTL home and five navigation tabs', (tester) async {
    await tester.pumpWidget(const PrayerTimesIqApp());
    await pumpAppFrame(tester);

    expect(find.text('مواقيتي'), findsOneWidget);
    expect(find.text('مواقيت اليوم'), findsOneWidget);
    expect(find.text('الصلاة القادمة'), findsOneWidget);
    expect(find.text('الفجر'), findsOneWidget);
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
    await pumpAppFrame(tester);
    // Let the bundled JSON assets finish loading without waiting for the
    // continuously updating home clock.
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text('الأذكار والأدعية'), findsOneWidget);
    expect(find.text('أذكار الصباح'), findsOneWidget);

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
