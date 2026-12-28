import 'package:flutter_test/flutter_test.dart';
import 'package:mawaqiti_prayer_times/main.dart';

void main() {
  testWidgets('shows the five tabs of the mawaqiti gallery', (tester) async {
    await tester.pumpWidget(const MawaqitiApp());

    expect(find.text('الرئيسية'), findsOneWidget);
    expect(find.text('الأذكار'), findsOneWidget);
    expect(find.text('القبلة'), findsOneWidget);
    expect(find.text('الشهر'), findsOneWidget);
    expect(find.text('الإعدادات'), findsOneWidget);
  });
}
