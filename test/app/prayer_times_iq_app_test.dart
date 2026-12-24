import 'package:flutter_test/flutter_test.dart';
import 'package:prayer_times_iq/app/prayer_times_iq_app.dart';

void main() {
  testWidgets('starts in Arabic RTL and clearly marks foundation status',
      (tester) async {
    await tester.pumpWidget(const PrayerTimesIqApp());

    expect(find.text('PrayerTimes-IQ'), findsOneWidget);
    expect(find.text('رفيقك الإسلامي اليومي'), findsOneWidget);
    expect(find.textContaining('أساس التطبيق فقط'), findsOneWidget);

    final directionality = tester.widget<Directionality>(
      find.byType(Directionality).first,
    );
    expect(directionality.textDirection, TextDirection.rtl);
  });
}
