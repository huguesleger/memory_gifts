import 'package:flutter/material.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/widgets/logo/app_logo.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) => const Scaffold(
        backgroundColor: AppColors.violet600,
        body: Center(child: AppLogo(color: AppColors.white, size: 28)),
      );
}
