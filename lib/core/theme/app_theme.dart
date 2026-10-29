import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_radius.dart';
import 'app_spacing.dart';
import 'app_typography.dart';

/// Material 3 themes built from the design-system tokens.
///
/// Set [googleFonts] to false in tests so no font download is attempted.
abstract final class AppTheme {
  static ThemeData light({bool googleFonts = true}) => _build(
    googleFonts: googleFonts,
    colorScheme: const ColorScheme(
      brightness: Brightness.light,
      primary: AppColors.accent,
      onPrimary: AppColors.onAccent,
      primaryContainer: AppColors.accentWash,
      onPrimaryContainer: AppColors.accentPress,
      secondary: AppColors.support,
      onSecondary: AppColors.onAccent,
      secondaryContainer: AppColors.supportWash,
      onSecondaryContainer: AppColors.support,
      tertiary: AppColors.highlight,
      onTertiary: AppColors.ink,
      tertiaryContainer: AppColors.highlightWash,
      onTertiaryContainer: AppColors.ink,
      error: AppColors.error,
      onError: AppColors.onAccent,
      errorContainer: AppColors.errorWash,
      onErrorContainer: AppColors.error,
      surface: AppColors.surface,
      onSurface: AppColors.ink,
      onSurfaceVariant: AppColors.inkSecondary,
      surfaceContainerLowest: AppColors.surface,
      surfaceContainerLow: AppColors.canvas,
      surfaceContainer: AppColors.canvas,
      surfaceContainerHigh: AppColors.surfaceSunk,
      surfaceContainerHighest: AppColors.surfaceSunk,
      outline: AppColors.inkTertiary,
      outlineVariant: AppColors.hairline,
      inverseSurface: AppColors.ink,
      onInverseSurface: AppColors.canvas,
      inversePrimary: AppColors.accentDark,
    ),
    canvas: AppColors.canvas,
    ink: AppColors.ink,
    inkSecondary: AppColors.inkSecondary,
    inkTertiary: AppColors.inkTertiary,
    hairline: AppColors.hairline,
    accent: AppColors.accent,
    onAccent: AppColors.onAccent,
    accentWash: AppColors.accentWash,
    surface: AppColors.surface,
  );

  static ThemeData dark({bool googleFonts = true}) => _build(
    googleFonts: googleFonts,
    colorScheme: const ColorScheme(
      brightness: Brightness.dark,
      primary: AppColors.accentDark,
      onPrimary: AppColors.onAccentDark,
      primaryContainer: AppColors.accentWashDark,
      onPrimaryContainer: AppColors.accentPressDark,
      secondary: AppColors.supportDark,
      onSecondary: AppColors.onAccentDark,
      secondaryContainer: AppColors.supportWashDark,
      onSecondaryContainer: AppColors.supportDark,
      tertiary: AppColors.highlightDark,
      onTertiary: AppColors.onAccentDark,
      tertiaryContainer: AppColors.highlightWashDark,
      onTertiaryContainer: AppColors.highlightDark,
      error: AppColors.errorDark,
      onError: AppColors.onAccentDark,
      errorContainer: AppColors.errorWashDark,
      onErrorContainer: AppColors.errorDark,
      surface: AppColors.surfaceDark,
      onSurface: AppColors.inkDark,
      onSurfaceVariant: AppColors.inkSecondaryDark,
      surfaceContainerLowest: AppColors.surfaceSunkDark,
      surfaceContainerLow: AppColors.canvasDark,
      surfaceContainer: AppColors.canvasDark,
      surfaceContainerHigh: AppColors.surfaceDark,
      surfaceContainerHighest: AppColors.surfaceSunkDark,
      outline: AppColors.inkTertiaryDark,
      outlineVariant: AppColors.hairlineDark,
      inverseSurface: AppColors.inkDark,
      onInverseSurface: AppColors.canvasDark,
      inversePrimary: AppColors.accent,
    ),
    canvas: AppColors.canvasDark,
    ink: AppColors.inkDark,
    inkSecondary: AppColors.inkSecondaryDark,
    inkTertiary: AppColors.inkTertiaryDark,
    hairline: AppColors.hairlineDark,
    accent: AppColors.accentDark,
    onAccent: AppColors.onAccentDark,
    accentWash: AppColors.accentWashDark,
    surface: AppColors.surfaceDark,
  );

  static ThemeData _build({
    required bool googleFonts,
    required ColorScheme colorScheme,
    required Color canvas,
    required Color ink,
    required Color inkSecondary,
    required Color inkTertiary,
    required Color hairline,
    required Color accent,
    required Color onAccent,
    required Color accentWash,
    required Color surface,
  }) {
    final TextTheme textTheme = AppTypography.textTheme(
      googleFonts: googleFonts,
      ink: ink,
      inkSecondary: inkSecondary,
      inkTertiary: inkTertiary,
    );
    const StadiumBorder pill = StadiumBorder();

    return ThemeData(
      useMaterial3: true,
      brightness: colorScheme.brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: canvas,
      textTheme: textTheme,
      dividerTheme: DividerThemeData(color: hairline, thickness: 1, space: 1),
      appBarTheme: AppBarTheme(
        centerTitle: true,
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: ink,
        titleTextStyle: textTheme.titleMedium,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        indicatorColor: accentWash,
        labelTextStyle: WidgetStateProperty.resolveWith((
          Set<WidgetState> states,
        ) {
          final bool selected = states.contains(WidgetState.selected);
          return textTheme.labelMedium?.copyWith(
            color: selected ? accent : inkTertiary,
            letterSpacing: 0,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((Set<WidgetState> states) {
          final bool selected = states.contains(WidgetState.selected);
          return IconThemeData(color: selected ? accent : inkTertiary);
        }),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: accent,
          foregroundColor: onAccent,
          minimumSize: const Size(64, 52),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg + AppSpacing.xxs,
          ),
          shape: pill,
          textStyle: textTheme.titleSmall,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: accent,
          minimumSize: const Size(64, 52),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg + AppSpacing.xxs,
          ),
          side: BorderSide(color: accent, width: 1.5),
          shape: pill,
          textStyle: textTheme.titleSmall,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: accent,
          textStyle: textTheme.titleSmall,
        ),
      ),
      cardTheme: CardThemeData(
        color: surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.mdAll,
          side: BorderSide(color: hairline),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: surface,
        surfaceTintColor: Colors.transparent,
        shape: const RoundedRectangleBorder(borderRadius: AppRadius.lgAll),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: surface,
        surfaceTintColor: Colors.transparent,
        shape: const RoundedRectangleBorder(borderRadius: AppRadius.lgTop),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: colorScheme.inverseSurface,
        contentTextStyle: textTheme.bodyMedium?.copyWith(
          color: colorScheme.onInverseSurface,
        ),
        shape: const RoundedRectangleBorder(borderRadius: AppRadius.smAll),
      ),
    );
  }
}
