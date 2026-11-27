import 'package:flutter/services.dart' show rootBundle;
import 'package:isar_community/isar.dart';

import '../domain/manual_search.dart';
import 'manual_chunk.dart';

typedef ManualAssetLoader = Future<String> Function(String path);

/// Offline first-aid knowledge base backed by bundled Markdown manuals.
///
/// Manuals are parsed into sections, persisted in Isar, and indexed in memory
/// as an inverted token index so queries stay well below 50 ms.
class LocalRAGService implements ManualSearch {
  LocalRAGService._(this._isar, this._assetLoader);

  static const String databaseName = 'rescueagent_manuals';
  static const List<String> manualPaths = <String>[
    'assets/manuals/cpr.md',
    'assets/manuals/bleeding.md',
    'assets/manuals/burns.md',
    'assets/manuals/fractures.md',
  ];

  static const Set<String> stopWords = <String>{
    'a', 'an', 'and', 'are', 'do', 'for', 'how', 'i', 'in', 'is', 'it',
    'of', 'on', 'or', 'the', 'to', 'treat', 'treatment', 'what', 'with',
  };

  final Isar _isar;
  final ManualAssetLoader _assetLoader;
  final Map<String, Set<int>> _invertedIndex = <String, Set<int>>{};
  final Map<int, ManualChunk> _chunksById = <int, ManualChunk>{};
  bool _initialized = false;

  static Future<LocalRAGService> create({
    required String directory,
    ManualAssetLoader? assetLoader,
  }) async {
    final isar = await Isar.open(
      [ManualChunkSchema],
      directory: directory,
      name: databaseName,
    );
    final service = LocalRAGService._(
      isar,
      assetLoader ?? ((path) => rootBundle.loadString(path)),
    );
    await service.initialize();
    return service;
  }

  /// Loads, parses, persists and indexes all bundled manuals.
  Future<void> initialize() async {
    final chunks = <ManualChunk>[];
    for (final path in manualPaths) {
      final markdown = await _assetLoader(path);
      chunks.addAll(_parseMarkdown(path, markdown));
    }

    await _isar.writeTxn(() async {
      await _isar.manualChunks.clear();
      for (final chunk in chunks) {
        await _isar.manualChunks.put(chunk);
      }
    });

    _invertedIndex.clear();
    _chunksById.clear();

    final persisted = await _isar.manualChunks.where().findAll();
    for (final chunk in persisted) {
      final id = chunk.id;
      if (id == null) continue;
      _chunksById[id] = chunk;
      for (final token in tokenize(chunk.searchText)) {
        _invertedIndex.putIfAbsent(token, () => <int>{}).add(id);
      }
    }
    _initialized = true;
  }

  static List<ManualChunk> parseMarkdownForTesting(String path, String markdown) {
    return _parseMarkdown(path, markdown);
  }

  /// Returns the most relevant manual sections for [query].
  @override
  Future<List<String>> searchManuals(String query) async {
    if (!_initialized) await initialize();

    final tokens = tokenize(query).toSet();
    if (tokens.isEmpty) return const <String>[];

    final scores = <int, int>{};
    for (final token in tokens) {
      for (final id in _invertedIndex[token] ?? <int>{}) {
        scores[id] = (scores[id] ?? 0) + 1;
      }
    }
    if (scores.isEmpty) return const <String>[];

    final ranked = scores.entries.toList()
      ..sort((a, b) {
        final byScore = b.value.compareTo(a.value);
        return byScore != 0 ? byScore : a.key.compareTo(b.key);
      });

    return ranked
        .take(3)
        .map((entry) => _chunksById[entry.key]!.content.trim())
        .toList(growable: false);
  }

  int get indexedChunkCount => _chunksById.length;

  Future<void> close() => _isar.close();

  static List<ManualChunk> _parseMarkdown(String path, String markdown) {
    final manualId = path.split('/').last.replaceFirst(RegExp(r'\.md$'), '');
    final sections = markdown.split(RegExp(r'(?=^##\s)', multiLine: true));
    final chunks = <ManualChunk>[];

    for (final section in sections) {
      final trimmed = section.trim();
      if (trimmed.isEmpty || trimmed.startsWith('# ')) continue;

      final title = trimmed.split('\n').first.replaceFirst('## ', '').trim();
      chunks.add(
        ManualChunk(
          manualId: manualId,
          title: title,
          content: trimmed,
          searchText: tokenize('$title $trimmed').join(' '),
        ),
      );
    }
    return chunks;
  }

  /// Lower-cases and splits on non-alphanumeric characters, dropping stop
  /// words and adding a simple singular form for plural tokens.
  static List<String> tokenize(String text) {
    final words = RegExp(r'[a-z0-9]+').allMatches(text.toLowerCase());
    final tokens = <String>[];
    for (final match in words) {
      final word = match.group(0)!;
      if (stopWords.contains(word)) continue;
      tokens.add(word);
      if (word.length > 3 && word.endsWith('s')) {
        tokens.add(word.substring(0, word.length - 1));
      }
    }
    return tokens;
  }
}
