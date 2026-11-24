import 'package:flutter/material.dart';

import '../../../theme/app_theme.dart';

class GradientScrim extends StatelessWidget {
  const GradientScrim({
    super.key,
    required this.startStop,
    required this.endAlpha,
  });

  final double startStop;
  final double endAlpha;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppColors.scrim.withValues(alpha: 0),
            AppColors.scrim.withValues(alpha: endAlpha),
          ],
          stops: [startStop, 1],
        ),
      ),
    );
  }
}