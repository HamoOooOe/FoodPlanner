import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class AnimationImageSplash extends StatefulWidget {
  const new({super.key, required this.theme});
  final ThemeData theme;

  @override
  State<AnimationImageSplash> createState() => _AnimationImageSplashState();
}

class _AnimationImageSplashState extends State<AnimationImageSplash> {
  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    return SizedBox(
      width: 220,
      height: 220,
      child: Lottie.asset(
        'assets/lottie/splash.json',
        animate: !reduceMotion,
        repeat: true,
        errorBuilder: (_, _, _) => Icon(
          Icons.restaurant,
          size: 96,
          color: widget.theme.colorScheme.primary,
        ),
      ),
    );
  }
}
