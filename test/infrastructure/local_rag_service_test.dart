import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:isar_community/isar.dart';
import 'package:rescue_agent/infrastructure/local_rag_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Directory directory;
  late LocalRAGService rag;

  setUpAll(() async {
    await Isar.initializeIsarCore(download: true);
  });

  setUp(() async {
    directory = await Directory.systemTemp.createTemp('rescueagent_rag_');
    rag = await LocalRAGService.create(directory: directory.path);
  });

  tearDown(() async {
    await rag.close();
    if (directory.existsSync()) directory.deleteSync(recursive: true);
  });

  group('LocalRAGService', () {
    test('loads and indexes all bundled manuals', () {
      expect(rag.indexedChunkCount, greaterThanOrEqualTo(12));
    });

    test('parses Markdown sections into titled steps', () {
      const markdown = '''
# Burns

Emergency reference only.

## Second-Degree Burns

1. Cool the burn under cool running water for 20 minutes.
2. Cover with a clean dressing.
''';
      final chunks = LocalRAGService.parseMarkdownForTesting(
        'assets/manuals/burns.md',
        markdown,
      );

      expect(chunks, hasLength(1));
      expect(chunks.single.manualId, 'burns');
      expect(chunks.single.title, 'Second-Degree Burns');
      expect(
        chunks.single.content,
        contains('Cool the burn under cool running water for 20 minutes.'),
      );
    });

    test('returns exact burn steps in under 50ms while offline', () async {
      final stopwatch = Stopwatch()..start();
      final results = await rag.searchManuals(
        'How to treat second degree burn',
      );
      stopwatch.stop();

      expect(results, isNotEmpty);
      expect(
        results.first,
        contains('Cool the burn under cool running water for 20 minutes.'),
      );
      expect(
        results.first,
        contains(
          'Do not break blisters and do not apply ice, creams or antiseptic liquids.',
        ),
      );
      expect(stopwatch.elapsedMilliseconds, lessThan(50));
    });

    test('routes other conditions to the correct manual', () async {
      final bleeding = await rag.searchManuals('severe bleeding tourniquet');
      expect(
        bleeding.join('\n'),
        contains('Tighten until the bleeding stops completely'),
      );

      final cpr = await rag.searchManuals('adult cpr not breathing');
      expect(
        cpr.join('\n'),
        contains('Push hard and fast at 100-120 compressions per minute'),
      );
    });
  });
}
