import 'package:flutter/material.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';

class WelcomeIllustration extends StatelessWidget {
  const WelcomeIllustration({super.key});

  @override
  Widget build(BuildContext context) => Center(
        child: Container(
          width: 200,
          height: 200,
          decoration: const BoxDecoration(
            color: AppColors.violet300,
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.card_giftcard_rounded,
            size: 110,
            color: AppColors.apricot,
          ),
        ),
      );
}
