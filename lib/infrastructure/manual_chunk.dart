import 'package:isar_community/isar.dart';

part 'manual_chunk.g.dart';

/// A searchable section of a bundled Markdown emergency manual.
@collection
class ManualChunk {
  ManualChunk({
    this.id,
    required this.manualId,
    required this.title,
    required this.content,
    required this.searchText,
  });

  Id? id;

  @Index(type: IndexType.value, caseSensitive: false)
  String manualId;

  String title;
  String content;

  /// Lower-cased title and body used to build the in-memory token index.
  String searchText;
}
