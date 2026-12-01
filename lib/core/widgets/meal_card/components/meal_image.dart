import 'package:flutter/material.dart';

import '../../../../domain/models/meal_summary.dart';
import '../../../router/routes.dart';
import '../../states.dart';

class MealImage extends StatelessWidget {
  const MealImage({
    super.key,
    required this.meal,
    required this.size,
    required this.cacheWidth,
    required this.heroEnabled,
  });

  final MealSummary meal;
  final String size;
  final int cacheWidth;
  final bool heroEnabled;

  @override
  Widget build(BuildContext context) {
    final image = AppNetworkImage(
      AppNetworkImage.sized(meal.thumb, size),
      cacheWidth: cacheWidth,
    );

    if (!heroEnabled) return image;

    return HeroMode(
      enabled: TickerMode.valuesOf(context).enabled,
      child: Hero(
        tag: Routes.heroTag(meal.id),
        child: image,
      ),
    );
  }
}