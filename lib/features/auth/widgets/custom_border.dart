import 'package:flutter/material.dart';
import 'package:foodplanner/utils/app_sizes.dart';

class CustomBorder extends StatelessWidget {
  const CustomBorder({super.key, this.text = 'OR CONTINUE WITH'});

  final String text;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colors = Theme.of(context).colorScheme;
    return Row(
      children: <Widget>[
        Expanded(
          child: Container(
            height: 1,
            color: colors.outlineVariant.withValues(alpha: 0.4),
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: AppSizes.md),
          child: Text(
            text,
            style: TextStyle(
              fontSize: 11,
              letterSpacing: 1.2,
              fontWeight: FontWeight.w600,
              color: colors.onSurfaceVariant.withValues(alpha: 0.7),
            ),
          ),
        ),
        Expanded(
          child: Container(
            height: 1,
            color: colors.outlineVariant.withValues(alpha: 0.4),
          ),
        ),
      ],
    );
  }
}
