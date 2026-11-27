import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../domain/triage_severity.dart';

/// Industrial design tokens from the RescueAgent UI/UX specification.
abstract final class AppColors {
  static const Color backgroundDark = Color(0xFF0D0E10);
  static const Color surfaceSlate = Color(0xFF1E2228);
  static const Color slateBorder = Color(0xFF333A42);
  static const Color tacticalCyan = Color(0xFF00838F);
  static const Color cyanSoft = Color(0xFF80DEEA);
  static const Color primaryText = Color(0xFFF5F7FA);
  static const Color secondaryText = Color(0xFFAAB4C0);
  static const Color redImmediate = Color(0xFFC62828);
  static const Color yellowDelayed = Color(0xFFEF6C00);
  static const Color greenMinor = Color(0xFF2E7D32);
  static const Color blackDeceased = Color(0xFF424242);
}

/// Strict 8-point spacing scale.
abstract final class AppSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;
}

abstract final class AppRadius {
  static const double card = 8;
  static const double sheet = 12;
  static const double pill = 24;
}

/// Shared severity presentation rules.
abstract final class AppSeverity {
  static Color color(TriageSeverity severity) => switch (severity) {
        TriageSeverity.redImmediate => AppColors.redImmediate,
        TriageSeverity.yellowDelayed => AppColors.yellowDelayed,
        TriageSeverity.greenMinor => AppColors.greenMinor,
        TriageSeverity.blackDeceased => AppColors.blackDeceased,
      };

  static String code(TriageSeverity severity) => switch (severity) {
        TriageSeverity.redImmediate => 'P1 - RED IMMEDIATE',
        TriageSeverity.yellowDelayed => 'P2 - YELLOW DELAYED',
        TriageSeverity.greenMinor => 'P3 - GREEN MINOR',
        TriageSeverity.blackDeceased => 'P4 - BLACK DECEASED',
      };

  static Color onColor(TriageSeverity severity) =>
      severity == TriageSeverity.yellowDelayed
          ? AppColors.backgroundDark
          : Colors.white;
}

/// High-contrast Material 3 dark theme.
class AppTheme {
  static ThemeData dark() {
    final base = ThemeData.dark(useMaterial3: true);
    final colorScheme = ColorScheme.fromSeed(
      seedColor: AppColors.tacticalCyan,
      brightness: Brightness.dark,
      surface: AppColors.surfaceSlate,
      primary: AppColors.tacticalCyan,
      error: AppColors.redImmediate,
    ).copyWith(
      onPrimary: Colors.white,
      onSurface: AppColors.primaryText,
      surfaceContainer: AppColors.surfaceSlate,
      surfaceContainerHighest: AppColors.surfaceSlate,
    );

    return base.copyWith(
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.backgroundDark,
      canvasColor: AppColors.backgroundDark,
      dividerColor: AppColors.slateBorder,
      cardTheme: CardThemeData(
        color: AppColors.surfaceSlate,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.card),
          side: const BorderSide(color: AppColors.slateBorder, width: 1),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: AppColors.surfaceSlate,
        indicatorColor: AppColors.tacticalCyan,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        labelTextStyle: WidgetStateProperty.all(
          const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            color: AppColors.primaryText,
            letterSpacing: 0.6,
          ),
        ),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          return IconThemeData(
            color: states.contains(WidgetState.selected)
                ? AppColors.primaryText
                : AppColors.secondaryText,
            size: 24,
          );
        }),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.tacticalCyan,
          foregroundColor: Colors.white,
          disabledBackgroundColor: AppColors.slateBorder,
          minimumSize: const Size(48, 48),
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.card),
          ),
          textStyle: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w800,
            letterSpacing: 1,
          ),
        ),
      ),
      chipTheme: base.chipTheme.copyWith(
        color: WidgetStateProperty.all(AppColors.surfaceSlate),
        selectedColor: AppColors.tacticalCyan,
        side: const BorderSide(color: AppColors.slateBorder),
        labelStyle: const TextStyle(
          color: AppColors.primaryText,
          fontWeight: FontWeight.w700,
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm,
        ),
      ),
      sliderTheme: SliderThemeData(
        activeTrackColor: AppColors.tacticalCyan,
        inactiveTrackColor: AppColors.slateBorder,
        thumbColor: AppColors.cyanSoft,
        overlayColor: AppColors.cyanSoft.withValues(alpha: 0.16),
        trackHeight: 4,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surfaceSlate,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.card),
          borderSide: const BorderSide(color: AppColors.slateBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.card),
          borderSide: const BorderSide(color: AppColors.slateBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.card),
          borderSide: const BorderSide(color: AppColors.tacticalCyan, width: 2),
        ),
        labelStyle: const TextStyle(color: AppColors.secondaryText),
        hintStyle: const TextStyle(color: AppColors.secondaryText),
      ),
      textTheme: base.textTheme.apply(
        bodyColor: AppColors.primaryText,
        displayColor: AppColors.primaryText,
      ),
    );
  }

  /// JetBrains Mono is reserved for coordinates, vitals, timers and hex data.
  static TextStyle mono({double size = 14, Color color = AppColors.primaryText}) {
    return GoogleFonts.jetBrainsMono(
      fontSize: size,
      color: color,
      fontWeight: FontWeight.w600,
    );
  }
}
