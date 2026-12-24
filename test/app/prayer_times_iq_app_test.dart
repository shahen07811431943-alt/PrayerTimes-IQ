import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:prayer_times_iq/app/prayer_times_iq_app.dart';

void main() {
  testWidgets('renders Arabic RTL home and bottom navigation', (tester) async {
    await tester.pumpWidget(const PrayerTimesIqApp());
    await tester.pumpAndSettle();

    expect(find.text('السلام عليكم'), findsOneWidget);
    expect(find.text('مواقيت اليوم'), findsOneWidget);
    expect(find.text('الصلاة القادمة'), findsOneWidget);
    expect(find.text('الفجر'), findsOneWidget);
    expect(find.text('العشاء'), findsOneWidget);
    expect(find.text('الرئيسية'), findsOneWidget);
    expect(find.text('الأقسام'), findsOneWidget);
    expect(find.text('الأدوات'), findsOneWidget);
    expect(find.text('الإعدادات'), findsOneWidget);

    final directionality = tester.widget<Directionality>(
      find.byType(Directionality).first,
    );
    expect(directionality.textDirection, TextDirection.rtl);
  });

  testWidgets('feature catalog opens a dedicated UI detail page', (tester) async {
    await tester.pumpWidget(const PrayerTimesIqApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('الأقسام'));
    await tester.pumpAndSettle();

    expect(find.text('كل الأقسام'), findsOneWidget);
    expect(find.text('القرآن الكريم'), findsOneWidget);
    expect(find.text('الحج والعمرة'), findsOneWidget);
    expect(find.text('المسبحة والزكاة'), findsOneWidget);

    await tester.tap(find.text('القبلة والبوصلة'));
    await tester.pumpAndSettle();
    expect(find.text('واجهة القسم • الوظائف والبيانات ستُربط في المرحلة التالية'), findsOneWidget);
  });
}
