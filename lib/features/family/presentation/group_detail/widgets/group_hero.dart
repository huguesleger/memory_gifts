import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_button.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/widgets/navigation/back_square_button.dart';
import 'package:memory_gifts/core/widgets/skeleton/app_skeletonizer.dart';
import 'package:memory_gifts/features/family/presentation/group_detail/widgets/group_hero_summary.dart';
import 'package:memory_gifts/features/group/domain/entities/family_group.dart';
import 'package:memory_gifts/features/people/domain/entities/person.dart';

class GroupHero extends StatelessWidget {
  const GroupHero({
    super.key,
    required this.group,
    required this.people,
    required this.uid,
    required this.onRename,
    required this.isLoading,
  });

  final FamilyGroup group;
  final List<Person> people;
  final String uid;
  final Option<VoidCallback> onRename;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.violet600,
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          20,
          MediaQuery.paddingOf(context).top + AppSpacing.m,
          20,
          AppSpacing.xl + AppRadius.hero,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const BackSquareButton(isOnColor: true),
                const Spacer(),
                ...onRename.match(
                  () => const <Widget>[],
                  (rename) => [
                    AppButton.ghostLight(
                      label: t.family.group.rename,
                      icon: const Some(Icon(LucideIcons.pencil, size: 20)),
                      isExpanded: false,
                      onPressed: Some(rename),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.l),
            AppSkeletonizer(
              enabled: isLoading,
              child: GroupHeroSummary(group: group, people: people, uid: uid),
            ),
          ],
        ),
      ),
    );
  }
}
