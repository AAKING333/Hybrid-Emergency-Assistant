import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shimmer/shimmer.dart';

import '../../infrastructure/local_rag_service.dart';
import '../theme/app_theme.dart';
import '../widgets/tactical_card.dart';

class _ManualSection {
  const _ManualSection(this.manualId, this.title, this.content);

  final String manualId;
  final String title;
  final String content;
}

/// Searchable offline first-aid protocols bundled with the application.
class ManualsScreen extends StatefulWidget {
  const ManualsScreen({super.key});

  @override
  State<ManualsScreen> createState() => _ManualsScreenState();
}

class _ManualsScreenState extends State<ManualsScreen> {
  final TextEditingController _search = TextEditingController();
  late final Future<List<_ManualSection>> _sections = _loadManuals();

  Future<List<_ManualSection>> _loadManuals() async {
    final sections = <_ManualSection>[];
    for (final path in LocalRAGService.manualPaths) {
      final markdown = await rootBundle.loadString(path);
      sections.addAll(
        LocalRAGService.parseMarkdownForTesting(path, markdown).map(
          (chunk) => _ManualSection(chunk.manualId, chunk.title, chunk.content),
        ),
      );
    }
    return sections;
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  'EMERGENCY MANUALS',
                  style:
                      AppTheme.mono(size: 22, color: AppColors.tacticalCyan),
                ),
                const SizedBox(height: AppSpacing.xs),
                const Text(
                  'Bundled protocols - available without network.',
                  style: TextStyle(color: AppColors.secondaryText, fontSize: 13),
                ),
                const SizedBox(height: AppSpacing.md),
                SizedBox(
                  height: 48,
                  child: TextField(
                    key: const Key('manual-search'),
                    controller: _search,
                    onChanged: (_) => setState(() {}),
                    style: const TextStyle(color: AppColors.primaryText),
                    decoration: const InputDecoration(
                      prefixIcon: Icon(Icons.search, color: AppColors.cyanSoft),
                      labelText: 'SEARCH PROTOCOLS',
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                Row(
                  children: const <Widget>[
                    Icon(Icons.cloud_off_outlined,
                        size: 16, color: AppColors.greenMinor),
                    SizedBox(width: AppSpacing.xs),
                    Text(
                      'OFFLINE READY',
                      style: TextStyle(
                        color: AppColors.greenMinor,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: FutureBuilder<List<_ManualSection>>(
              future: _sections,
              builder: (context, snapshot) {
                if (snapshot.connectionState != ConnectionState.done) {
                  return Shimmer.fromColors(
                    baseColor: AppColors.surfaceSlate,
                    highlightColor: AppColors.slateBorder,
                    child: ListView.builder(
                      padding: const EdgeInsets.all(AppSpacing.md),
                      itemCount: 3,
                      itemBuilder: (context, index) => Container(
                        height: 96,
                        margin: const EdgeInsets.only(bottom: AppSpacing.md),
                        decoration: BoxDecoration(
                          color: AppColors.surfaceSlate,
                          borderRadius: BorderRadius.circular(AppRadius.card),
                        ),
                      ),
                    ),
                  );
                }
                final query = _search.text.trim().toLowerCase();
                final sections = snapshot.data?.where((section) {
                      if (query.isEmpty) return true;
                      return section.title.toLowerCase().contains(query) ||
                          section.content.toLowerCase().contains(query);
                    }).toList() ??
                    <_ManualSection>[];

                if (sections.isEmpty) {
                  return Center(
                    child: Text(
                      'NO PROTOCOLS MATCH THIS SEARCH',
                      style: AppTheme.mono(size: 12),
                    ),
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                  ),
                  itemCount: sections.length,
                  itemBuilder: (context, index) {
                    final section = sections[index];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.md),
                      child: TacticalCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              '${section.manualId.toUpperCase()} / ${section.title.toUpperCase()}',
                              style: AppTheme.mono(
                                size: 12,
                                color: AppColors.cyanSoft,
                              ),
                            ),
                            const SizedBox(height: AppSpacing.sm),
                            Text(
                              section.content,
                              style: const TextStyle(
                                fontSize: 13,
                                color: AppColors.primaryText,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
