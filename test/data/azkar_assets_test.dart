import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('bundled original azkar JSON files are complete and connected', () async {
    final contents = jsonDecode(
      await rootBundle.loadString('assets/moakete/contents.json'),
    ) as List<dynamic>;
    final supplications = jsonDecode(
      await rootBundle.loadString('assets/moakete/supplications.json'),
    ) as List<dynamic>;

    expect(contents, hasLength(246));
    expect(supplications, hasLength(629));

    final contentIds = contents.map((item) => item['id'] as int).toSet();
    expect(contentIds, hasLength(246));
    expect(
      contents.any(
        (item) =>
            item['id'] == 1 && item['title'] == 'أذكار الصباح والمساء',
      ),
      isTrue,
    );

    final morningItems = supplications
        .where((item) => item['contentId'] == 1)
        .toList();
    expect(morningItems, hasLength(15));

    for (final content in contents) {
      expect(
        supplications.any((item) => item['contentId'] == content['id']),
        isTrue,
        reason: 'Content ${content['id']} must have supplications',
      );
    }

    for (final item in supplications) {
      expect(
        contentIds.contains(item['contentId']),
        isTrue,
        reason: 'Supplication references missing contentId ${item['contentId']}',
      );
      expect(item['parts'], isA<List<dynamic>>());
      expect((item['parts'] as List<dynamic>), isNotEmpty);
      for (final part in item['parts'] as List<dynamic>) {
        expect(part['text'], isA<String>());
        expect((part['text'] as String).trim(), isNotEmpty);
      }
    }
  });
}
