import 'package:flutter/material.dart';

/// Design-system color tokens (source: DEPI design canvas, tokens.css).
/// Warm editorial food-magazine palette: paprika accent, sage support,
/// saffron highlight, cream canvas.
abstract final class AppColors {
  // ---- Light ----
  static const Color canvas = Color(0xFFFAF6F0);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceSunk = Color(0xFFF1EBE1);
  static const Color hairline = Color.fromRGBO(36, 28, 22, 0.13);
  static const Color hairlineStrong = Color.fromRGBO(36, 28, 22, 0.22);
  static const Color ink = Color(0xFF241C16);
  static const Color inkSecondary = Color(0xFF6B6057);
  static const Color inkTertiary = Color(0xFF94897C);
  static const Color onAccent = Color(0xFFFFF8F1);
  static const Color accent = Color(0xFFC4552F); // paprika
  static const Color accentPress = Color(0xFFA8451F);
  static const Color accentWash = Color(0xFFF4DFD2);
  static const Color support = Color(0xFF6B7A5A); // sage
  static const Color supportWash = Color(0xFFE4E8DA);
  static const Color highlight = Color(0xFFD9A441); // saffron
  static const Color highlightWash = Color(0xFFF5E6C3);
  static const Color error = Color(0xFFA63A2A);
  static const Color errorWash = Color(0xFFF1DAD3);

  // ---- Dark ----
  static const Color canvasDark = Color(0xFF14100D);
  static const Color surfaceDark = Color(0xFF1E1813);
  static const Color surfaceSunkDark = Color(0xFF100D0A);
  static const Color hairlineDark = Color.fromRGBO(242, 235, 226, 0.12);
  static const Color hairlineStrongDark = Color.fromRGBO(242, 235, 226, 0.22);
  static const Color inkDark = Color(0xFFF2EBE2);
  static const Color inkSecondaryDark = Color(0xFFB3A89A);
  static const Color inkTertiaryDark = Color(0xFF7D7264);
  static const Color onAccentDark = Color(0xFF1B0F09);
  static const Color accentDark = Color(0xFFE07A50);
  static const Color accentPressDark = Color(0xFFEC9068);
  static const Color accentWashDark = Color.fromRGBO(224, 122, 80, 0.16);
  static const Color supportDark = Color(0xFF93A480);
  static const Color supportWashDark = Color.fromRGBO(147, 164, 128, 0.16);
  static const Color highlightDark = Color(0xFFE6B65C);
  static const Color highlightWashDark = Color.fromRGBO(230, 182, 92, 0.16);
  static const Color errorDark = Color(0xFFE0715C);
  static const Color errorWashDark = Color.fromRGBO(224, 113, 92, 0.16);

  // ---- Status (shared) ----
  static const Color success = support;
  static const Color warning = highlight;
}
