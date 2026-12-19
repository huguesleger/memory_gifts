import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/util/navigation/app_navigator.dart';
import 'package:memory_gifts/features/group_setup/presentation/choice/widgets/group_choice_card.dart';
import 'package:memory_gifts/features/group_setup/presentation/create_group/create_group_page_route.dart';
import 'package:memory_gifts/features/group_setup/presentation/join_group/join_group_page_route.dart';

class GroupChoiceCards extends StatelessWidget {
  const GroupChoiceCards({super.key});

  @override
  Widget build(BuildContext context) => Column(
    children: [
      GroupChoiceCard(
        icon: LucideIcons.house,
        iconColor: AppColors.violet600,
        iconBackground: AppColors.violet100,
        title: t.groupSetup.choice.createTitle,
        body: t.groupSetup.choice.createBody,
        isHighlighted: true,
        onTap: () => pushPage(context, const CreateGroupPageRoute()),
      ),
      const SizedBox(height: AppSpacing.m),
      GroupChoiceCard(
        icon: LucideIcons.keyRound,
        iconColor: AppColors.apricotDark,
        iconBackground: AppColors.apricotLight,
        title: t.groupSetup.choice.joinTitle,
        body: t.groupSetup.choice.joinBody,
        isHighlighted: false,
        onTap: () => pushPage(context, const JoinGroupPageRoute()),
      ),
    ],
  );
}
