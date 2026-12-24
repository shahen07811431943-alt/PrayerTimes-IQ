import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:prayer_times_iq/app/prayer_times_iq_app.dart';

void main() {
  testWidgets('renders polished Arabic prayer dashboard in RTL', (tester) async {
    await tester.pumpWidget(const PrayerTimesIqApp());
    await tester.pumpAndSettle();

    expect(find.text('مواقيت الصلاة'), findsOneWidget);
    expect(find.text('مواقيت اليوم'), findsOneWidget);
    expect(find.text('الصلاة القادمة'), findsOneWidget);
    expect(find.text('الفجر'), findsOneWidget);
    expect(find.text('العشاء'), findsOneWidget);
    expect(find.text('القادمة'), findsOneWidget);
    expect(find.textContaining('قيد التطوير'), findsNothing);

    final directionality = tester.widget<Directionality>(
      find.byType(Directionality).first,
    );
    expect(directionality.textDirection, TextDirection.rtl);
  });
}
