import 'package:flutter/material.dart';

class GivenIllustration extends StatelessWidget {
  const GivenIllustration({super.key});

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
    tween: Tween(begin: 0.4, end: 1),
    duration: const Duration(milliseconds: 900),
    curve: Curves.elasticOut,
    builder: (context, scale, child) =>
        Transform.scale(scale: scale, child: child),
    child: Image.asset('assets/illustrations/gift_given.png', height: 240),
  );
}
