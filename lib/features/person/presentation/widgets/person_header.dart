import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/widgets/feedback/show_info.dart';
import 'package:memory_gifts/core/widgets/skeleton/app_skeletonizer.dart';
import 'package:memory_gifts/features/person/presentation/model/person_overview.dart';
import 'package:memory_gifts/features/person/presentation/widgets/header_square_button.dart';
import 'package:memory_gifts/features/person/presentation/widgets/person_hero_identity.dart';
import 'package:memory_gifts/features/person/presentation/widgets/person_stats.dart';

class PersonHeader extends StatelessWidget {
  const PersonHeader({
    super.key,
    required this.overview,
    required this.isLoading,
  });

  final PersonOverview overview;
  final bool isLoading;

  @override
  Widget build(BuildContext context) => ColoredBox(
    color: AppColors.violet600,
    child: Column(
      children: [
        SafeArea(
          bottom: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.page,
              AppSpacing.m,
              AppSpacing.page,
              0,
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    HeaderSquareButton(
                      icon: LucideIcons.chevronLeft,
                      tooltip: t.person.back,
                      onTap: () => Navigator.of(context).pop(),
                    ),
                    HeaderSquareButton(
                      icon: LucideIcons.ellipsis,
                      tooltip: t.person.more,
                      // TODO: options de la fiche (modifier un profil enfant…).
                      onTap: () => showInfo(context, t.shell.comingSoon),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.l - 4),
                PersonHeroIdentity(person: overview.person),
                const SizedBox(height: AppSpacing.l + 4),
                AppSkeletonizer(
                  enabled: isLoading,
                  child: PersonStats(overview: overview),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.l + 4),
        Container(
          height: AppRadius.hero,
          decoration: BoxDecoration(
            color: AppColors.violet50,
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(AppRadius.hero),
            ),
          ),
        ),
      ],
    ),
  );
}
