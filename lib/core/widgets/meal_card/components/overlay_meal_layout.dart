import 'package:flutter/material.dart';

import 'gradient_scrim.dart';

class OverlayMealLayout extends StatelessWidget {
  const OverlayMealLayout({
    super.key,
    required this.image,
    required this.gradientStart,
    required this.gradientAlpha,
    required this.contentPadding,
    required this.favoriteOffset,
    required this.favoriteButton,
    required this.bottomContent,
  });

  final Widget image;
  final double gradientStart;
  final double gradientAlpha;
  final double contentPadding;
  final double favoriteOffset;
  final Widget favoriteButton;
  final Widget bottomContent;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        image,
        GradientScrim(
          startStop: gradientStart,
          endAlpha: gradientAlpha,
        ),
        PositionedDirectional(
          start: contentPadding,
          end: contentPadding,
          bottom: contentPadding,
          child: bottomContent,
        ),
        PositionedDirectional(
          top: favoriteOffset,
          end: favoriteOffset,
          child: favoriteButton,
        ),
      ],
    );
  }
}