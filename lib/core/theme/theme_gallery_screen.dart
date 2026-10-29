import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_radius.dart';
import 'app_spacing.dart';
import 'app_theme.dart';

/// DEBUG-ONLY screen that shows every design token (colors, type scale,
/// spacing, radius) in light and dark. The router registers it only when
/// `kDebugMode` is true; open it with
/// `flutter run --dart-define=START_ROUTE=/dev/theme-gallery`.
class ThemeGalleryScreen extends StatefulWidget {
  const ThemeGalleryScreen({super.key, this.googleFonts = true});

  /// Set to false in tests so no font download is attempted.
  final bool googleFonts;

  @override
  State<ThemeGalleryScreen> createState() => _ThemeGalleryScreenState();
}

class _ThemeGalleryScreenState extends State<ThemeGalleryScreen> {
  bool _dark = false;

  static const Map<String, Color> _light = <String, Color>{
    'canvas': AppColors.canvas,
    'surface': AppColors.surface,
    'surfaceSunk': AppColors.surfaceSunk,
    'hairline': AppColors.hairline,
    'hairlineStrong': AppColors.hairlineStrong,
    'ink': AppColors.ink,
    'inkSecondary': AppColors.inkSecondary,
    'inkTertiary': AppColors.inkTertiary,
    'onAccent': AppColors.onAccent,
    'accent': AppColors.accent,
    'accentPress': AppColors.accentPress,
    'accentWash': AppColors.accentWash,
    'support': AppColors.support,
    'supportWash': AppColors.supportWash,
    'highlight': AppColors.highlight,
    'highlightWash': AppColors.highlightWash,
    'error': AppColors.error,
    'errorWash': AppColors.errorWash,
    'success': AppColors.success,
    'warning': AppColors.warning,
  };

  static const Map<String, Color> _darkColors = <String, Color>{
    'canvasDark': AppColors.canvasDark,
    'surfaceDark': AppColors.surfaceDark,
    'surfaceSunkDark': AppColors.surfaceSunkDark,
    'hairlineDark': AppColors.hairlineDark,
    'hairlineStrongDark': AppColors.hairlineStrongDark,
    'inkDark': AppColors.inkDark,
    'inkSecondaryDark': AppColors.inkSecondaryDark,
    'inkTertiaryDark': AppColors.inkTertiaryDark,
    'onAccentDark': AppColors.onAccentDark,
    'accentDark': AppColors.accentDark,
    'accentPressDark': AppColors.accentPressDark,
    'accentWashDark': AppColors.accentWashDark,
    'supportDark': AppColors.supportDark,
    'supportWashDark': AppColors.supportWashDark,
    'highlightDark': AppColors.highlightDark,
    'highlightWashDark': AppColors.highlightWashDark,
    'errorDark': AppColors.errorDark,
    'errorWashDark': AppColors.errorWashDark,
  };

  static const Map<String, double> _spacing = <String, double>{
    'xxs': AppSpacing.xxs,
    'xs': AppSpacing.xs,
    'sm': AppSpacing.sm,
    'md': AppSpacing.md,
    'lg': AppSpacing.lg,
    'xl': AppSpacing.xl,
    'xxl': AppSpacing.xxl,
  };

  static const Map<String, BorderRadius> _radius = <String, BorderRadius>{
    'sm (12)': AppRadius.smAll,
    'md (16)': AppRadius.mdAll,
    'lg (24)': AppRadius.lgAll,
  };

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = _dark
        ? AppTheme.dark(googleFonts: widget.googleFonts)
        : AppTheme.light(googleFonts: widget.googleFonts);

    return Theme(
      data: theme,
      child: Builder(
        builder: (BuildContext context) => Scaffold(
          appBar: AppBar(
            title: const Text('Theme Gallery'),
            actions: <Widget>[
              const Icon(Icons.light_mode_outlined),
              Switch(
                value: _dark,
                onChanged: (bool value) => setState(() => _dark = value),
              ),
              const Icon(Icons.dark_mode_outlined),
              const SizedBox(width: AppSpacing.sm),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.all(AppSpacing.md),
            children: <Widget>[
              const _Section('Colors - light'),
              ..._light.entries.map(_swatch),
              const _Section('Colors - dark'),
              ..._darkColors.entries.map(_swatch),
              const _Section('Type scale'),
              ..._typeRows(Theme.of(context).textTheme),
              const _Section('Spacing'),
              ..._spacing.entries.map(
                (MapEntry<String, double> e) => _spacingRow(context, e),
              ),
              const _Section('Radius'),
              Wrap(
                spacing: AppSpacing.md,
                runSpacing: AppSpacing.md,
                children: <Widget>[
                  for (final MapEntry<String, BorderRadius> e
                      in _radius.entries)
                    _radiusBox(context, e),
                ],
              ),
              const SizedBox(height: AppSpacing.xl),
            ],
          ),
        ),
      ),
    );
  }

  Widget _swatch(MapEntry<String, Color> entry) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.xs),
      child: Row(
        children: <Widget>[
          Container(
            width: 56,
            height: 32,
            decoration: BoxDecoration(
              color: entry.value,
              borderRadius: AppRadius.smAll,
              border: Border.all(color: AppColors.hairlineStrong),
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Text(entry.key),
          const Spacer(),
          Text('#${entry.value.toARGB32().toRadixString(16).toUpperCase()}'),
        ],
      ),
    );
  }

  List<Widget> _typeRows(TextTheme t) {
    final Map<String, TextStyle?> styles = <String, TextStyle?>{
      'displayLarge': t.displayLarge,
      'displayMedium': t.displayMedium,
      'displaySmall': t.displaySmall,
      'headlineLarge': t.headlineLarge,
      'headlineMedium': t.headlineMedium,
      'headlineSmall': t.headlineSmall,
      'titleLarge': t.titleLarge,
      'titleMedium': t.titleMedium,
      'titleSmall': t.titleSmall,
      'bodyLarge': t.bodyLarge,
      'bodyMedium': t.bodyMedium,
      'bodySmall': t.bodySmall,
      'labelLarge': t.labelLarge,
      'labelMedium': t.labelMedium,
      'labelSmall': t.labelSmall,
    };
    return <Widget>[
      for (final MapEntry<String, TextStyle?> e in styles.entries)
        Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.xs),
          child: Text(
            '${e.key} - ${e.value?.fontSize?.toStringAsFixed(0)} px',
            style: e.value,
          ),
        ),
    ];
  }

  Widget _spacingRow(BuildContext context, MapEntry<String, double> e) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.xs),
      child: Row(
        children: <Widget>[
          SizedBox(width: 56, child: Text(e.key)),
          Container(
            width: e.value,
            height: AppSpacing.md,
            color: Theme.of(context).colorScheme.primary,
          ),
          const SizedBox(width: AppSpacing.sm),
          Text('${e.value.toStringAsFixed(0)} px'),
        ],
      ),
    );
  }

  Widget _radiusBox(BuildContext context, MapEntry<String, BorderRadius> e) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return Column(
      children: <Widget>[
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            color: scheme.primaryContainer,
            borderRadius: e.value,
            border: Border.all(color: scheme.primary),
          ),
        ),
        const SizedBox(height: AppSpacing.xxs),
        Text(e.key),
      ],
    );
  }
}

class _Section extends StatelessWidget {
  const _Section(this.title);

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.lg, bottom: AppSpacing.sm),
      child: Text(title, style: Theme.of(context).textTheme.titleMedium),
    );
  }
}
