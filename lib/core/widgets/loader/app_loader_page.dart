import 'package:flutter/material.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/widgets/loader/app_loader.dart';

class AppLoaderPage extends StatelessWidget {
  const AppLoaderPage({super.key});

  @override
  Widget build(BuildContext context) => const Scaffold(
    backgroundColor: AppColors.violet50,
    body: Center(child: AppLoader()),
  );
}
