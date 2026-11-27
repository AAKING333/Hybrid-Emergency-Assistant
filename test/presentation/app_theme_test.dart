import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:rescue_agent/domain/triage_severity.dart';
import 'package:rescue_agent/presentation/theme/app_theme.dart';

void main() {
  setUpAll(() {
    // Fonts are verified structurally; widget tests never fetch over HTTP.
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  testWidgets('dark theme initializes with industrial color tokens',
      (tester) async {
    final theme = AppTheme.dark();

    expect(theme.useMaterial3, isTrue);
    expect(theme.scaffoldBackgroundColor, AppColors.backgroundDark);
    expect(theme.colorScheme.primary, AppColors.tacticalCyan);
    expect(theme.colorScheme.surface, AppColors.surfaceSlate);
    expect(theme.colorScheme.error, AppColors.redImmediate);
    expect(theme.cardTheme.color, AppColors.surfaceSlate);
    expect(theme.navigationBarTheme.backgroundColor, AppColors.surfaceSlate);
    expect(
      theme.elevatedButtonTheme.style?.minimumSize?.resolve(<WidgetState>{}),
      const Size(48, 48),
    );

    await tester.pumpWidget(
      MaterialApp(theme: theme, home: const Scaffold(body: SizedBox.expand())),
    );
    final context = tester.element(find.byType(Scaffold));
    expect(
      Theme.of(context).scaffoldBackgroundColor,
      AppColors.backgroundDark,
    );
  });

  test('severity palette, spacing, radii and mono font comply', () {
    expect(AppColors.backgroundDark, const Color(0xFF0D0E10));
    expect(AppColors.surfaceSlate, const Color(0xFF1E2228));
    expect(AppColors.tacticalCyan, const Color(0xFF00838F));
    expect(AppSeverity.color(TriageSeverity.redImmediate),
        const Color(0xFFC62828));
    expect(AppSeverity.color(TriageSeverity.yellowDelayed),
        const Color(0xFFEF6C00));
    expect(AppSeverity.color(TriageSeverity.greenMinor),
        const Color(0xFF2E7D32));
    expect(AppSeverity.color(TriageSeverity.blackDeceased),
        const Color(0xFF424242));
    expect(AppSpacing.md, 16);
    expect(AppRadius.card, 8);
    expect(AppRadius.sheet, 12);
    expect(AppRadius.pill, 24);
    expect(AppTheme.mono().fontFamily, startsWith('JetBrainsMono'));
  });
}
