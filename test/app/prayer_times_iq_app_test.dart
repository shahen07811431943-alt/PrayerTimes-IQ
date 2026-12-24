import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:prayer_times_iq/app/prayer_times_iq_app.dart';

void main() {
  testWidgets('starts in Arabic RTL and clearly marks foundation status',
      (tester) async {
    await tester.pumpWidget(const PrayerTimesIqApp());

    expect(find.text('PrayerTimes-IQ'), findsOneWidget);
    expect(find.text('رفيقك الإسلامي اليومي'), findsOneWidget);
    expect(
      find.text(
        'النسخة الحالية هي أساس التطبيق فقط؛ لم تُنفذ بعد '
        'المواقيت أو المنبهات أو المحتوى الديني.',
      ),
      findsOneWidget,
    );

    final directionality = tester.widget<Directionality>(
      find.byType(Directionality).first,
    );
    expect(directionality.textDirection, TextDirection.rtl);
  });
}
