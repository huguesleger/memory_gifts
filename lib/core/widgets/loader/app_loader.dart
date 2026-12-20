import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class AppLoader extends StatelessWidget {
  const AppLoader({super.key, this.width = 72});

  final double width;

  @override
  Widget build(BuildContext context) => Lottie.asset(
    'assets/animations/dots_loader.json',
    width: width,
    fit: BoxFit.contain,
  );
}
