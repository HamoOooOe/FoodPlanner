import 'package:flutter/material.dart';
import 'package:foodplanner/utils/app_sizes.dart';

class CustomBorder extends StatelessWidget {
  final String text;
   const CustomBorder({super.key,required this.text});
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 1,
            color: Theme.of(context).colorScheme.outlineVariant,
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: AppSizes.w3,
          ),
          child: Text(
            text,
            style: TextStyle(
              fontSize: AppSizes.f12,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ),
        Expanded(
          child: Container(
            height: 1,
            color: Theme.of(context).colorScheme.outlineVariant,
          ),
        ),
      ],
    );
  }
}
