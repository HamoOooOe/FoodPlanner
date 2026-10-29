import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Design-system type scale: Playfair Display for display text and
/// Plus Jakarta Sans for everything else.
///
/// Pass `googleFonts: false` (tests, offline demos) to use the platform font
/// with the same sizes and weights.
abstract final class AppTypography {
  static TextStyle _display(
    bool googleFonts, {
    required double size,
    required double line,
    required Color color,
    double spacing = -0.01,
  }) {
    final TextStyle base = googleFonts
        ? GoogleFonts.playfairDisplay()
        : const TextStyle();
    return base.copyWith(
      fontSize: size,
      height: line / size,
      fontWeight: FontWeight.w600,
      letterSpacing: size * spacing,
      color: color,
    );
  }

  static TextStyle _body(
    bool googleFonts, {
    required double size,
    required double line,
    required FontWeight weight,
    required Color color,
    double letterSpacing = 0,
  }) {
    final TextStyle base = googleFonts
        ? GoogleFonts.plusJakartaSans()
        : const TextStyle();
    return base.copyWith(
      fontSize: size,
      height: line / size,
      fontWeight: weight,
      letterSpacing: letterSpacing,
      color: color,
    );
  }

  /// Builds the full Material [TextTheme] for the given ink colors.
  static TextTheme textTheme({
    required bool googleFonts,
    required Color ink,
    required Color inkSecondary,
    required Color inkTertiary,
  }) {
    return TextTheme(
      displayLarge: _display(googleFonts, size: 40, line: 44, color: ink),
      displayMedium: _display(googleFonts, size: 32, line: 38, color: ink),
      displaySmall: _display(
        googleFonts,
        size: 26,
        line: 32,
        color: ink,
        spacing: -0.005,
      ),
      headlineLarge: _display(googleFonts, size: 32, line: 38, color: ink),
      headlineMedium: _display(
        googleFonts,
        size: 26,
        line: 32,
        color: ink,
        spacing: -0.005,
      ),
      headlineSmall: _body(
        googleFonts,
        size: 22,
        line: 28,
        weight: FontWeight.w700,
        color: ink,
      ),
      titleLarge: _body(
        googleFonts,
        size: 22,
        line: 28,
        weight: FontWeight.w700,
        color: ink,
      ),
      titleMedium: _body(
        googleFonts,
        size: 18,
        line: 24,
        weight: FontWeight.w700,
        color: ink,
      ),
      titleSmall: _body(
        googleFonts,
        size: 16,
        line: 22,
        weight: FontWeight.w700,
        color: ink,
      ),
      bodyLarge: _body(
        googleFonts,
        size: 16,
        line: 24,
        weight: FontWeight.w400,
        color: ink,
      ),
      bodyMedium: _body(
        googleFonts,
        size: 14,
        line: 20,
        weight: FontWeight.w400,
        color: inkSecondary,
      ),
      bodySmall: _body(
        googleFonts,
        size: 13,
        line: 18,
        weight: FontWeight.w400,
        color: inkSecondary,
      ),
      labelLarge: _body(
        googleFonts,
        size: 12,
        line: 16,
        weight: FontWeight.w700,
        color: ink,
        letterSpacing: 0.36,
      ),
      labelMedium: _body(
        googleFonts,
        size: 12,
        line: 16,
        weight: FontWeight.w700,
        color: ink,
        letterSpacing: 0.36,
      ),
      labelSmall: _body(
        googleFonts,
        size: 11,
        line: 14,
        weight: FontWeight.w600,
        color: inkTertiary,
        letterSpacing: 0.55,
      ),
    );
  }
}
