import 'package:flutter/material.dart';

class TextSplashScreen extends StatelessWidget {
  const new({
    super.key,
    required this.theme,
  });

  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Text('Food Planner', style: theme.textTheme.headlineMedium);
  }
}
