import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/widgets/navigation/square_icon_button.dart';
import 'package:memory_gifts/features/gift_given/presentation/model/given_gift.dart';
import 'package:memory_gifts/features/gift_given/presentation/widgets/given_actions.dart';
import 'package:memory_gifts/features/gift_given/presentation/widgets/given_confetti.dart';
import 'package:memory_gifts/features/gift_given/presentation/widgets/given_gift_card.dart';
import 'package:memory_gifts/features/gift_given/presentation/widgets/given_illustration.dart';
import 'package:memory_gifts/features/gift_given/presentation/widgets/given_message.dart';

class GiftGivenScreen extends StatelessWidget {
  const GiftGivenScreen({super.key, required this.given});

  final GivenGift given;

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppColors.violet600,
    body: Stack(
      children: [
        const Positioned.fill(child: GivenConfetti()),
        SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.page,
                  AppSpacing.s,
                  AppSpacing.page,
                  0,
                ),
                child: Align(
                  alignment: Alignment.centerRight,
                  child: SquareIconButton(
                    icon: LucideIcons.x,
                    tooltip: t.giftGiven.close,
                    background: AppColors.white.withValues(alpha: 0.16),
                    foreground: AppColors.white,
                    border: Colors.transparent,
                    onTap: () => Navigator.of(context).pop(),
                  ),
                ),
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  children: [
                    const GivenIllustration(),
                    const SizedBox(height: AppSpacing.m),
                    GivenMessage(given: given),
                    const SizedBox(height: AppSpacing.l),
                    GivenGiftCard(given: given),
                  ],
                ),
              ),
              const Padding(
                padding: EdgeInsets.fromLTRB(
                  AppSpacing.page,
                  AppSpacing.s,
                  AppSpacing.page,
                  AppSpacing.s,
                ),
                child: GivenActions(),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
