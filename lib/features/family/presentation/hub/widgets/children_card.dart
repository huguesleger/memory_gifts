import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:fpdart/fpdart.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/widgets/avatar/person_avatar.dart';
import 'package:memory_gifts/features/family/presentation/hub/model/family_overview.dart';
import 'package:memory_gifts/features/family/presentation/hub/widgets/list_row.dart';
import 'package:memory_gifts/features/family/presentation/widgets/family_texts.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/check_list_card.dart';

class ChildrenCard extends StatelessWidget {
  const ChildrenCard({
    super.key,
    required this.children,
    required this.onOpen,
    required this.onAdd,
  });

  final List<ChildSummary> children;
  final ValueChanged<ChildSummary> onOpen;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) => CheckListCard(
    rows: [
      for (final summary in children)
        ListRow(
          leading: PersonAvatar(
            initial: summary.child.displayName.trim().isEmpty
                ? '?'
                : summary.child.displayName
                      .trim()
                      .characters
                      .first
                      .toUpperCase(),
            photoUrl: summary.child.photoUrl,
            size: 48,
            colors: PersonAvatar.colorsOf(summary.child.id),
          ),
          title: summary.child.displayName,
          subtitle: Some(childBirthdayLine(summary.child, DateTime.now())),
          detail: Some(_details(summary)),
          onTap: () => onOpen(summary),
        ),
      Skeleton.keep(
        child: ListRow(
          leading: const Icon(LucideIcons.plus, color: AppColors.violet600),
          title: t.family.addChild,
          titleColor: AppColors.violet600,
          hasChevron: false,
          onTap: onAdd,
        ),
      ),
    ],
  );

  String _details(ChildSummary summary) {
    final groups = groupsLabel(summary.child.groupIds.length);
    return summary.otherParents.isEmpty
        ? t.family.childIn(groups: groups)
        : t.family.childWith(
            name: summary.otherParents.map((p) => p.displayName).join(', '),
            groups: groups,
          );
  }
}
