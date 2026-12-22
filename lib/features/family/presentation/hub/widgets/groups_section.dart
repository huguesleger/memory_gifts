import 'package:flutter/material.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';
import 'package:memory_gifts/core/util/navigation/app_navigator.dart';
import 'package:memory_gifts/features/family/presentation/group_detail/group_detail_page_route.dart';
import 'package:memory_gifts/features/family/presentation/hub/model/family_overview.dart';
import 'package:memory_gifts/features/family/presentation/hub/widgets/admin_badge.dart';
import 'package:memory_gifts/features/family/presentation/hub/widgets/group_card.dart';
import 'package:memory_gifts/features/profile/domain/entities/app_user.dart';

class GroupsSection extends StatelessWidget {
  const GroupsSection({super.key, required this.groups, required this.user});

  final List<GroupSummary> groups;
  final AppUser user;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      if (groups.isEmpty)
        Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.m),
          child: Text(
            t.family.noGroups,
            style: AppTypo.body.copyWith(fontSize: 15),
          ),
        ),
      for (final summary in groups) ...[
        Padding(
          padding: const EdgeInsets.only(
            left: AppSpacing.xs,
            bottom: AppSpacing.m - 4,
          ),
          child: Row(
            spacing: AppSpacing.s + 2,
            children: [
              Flexible(
                child: Text(
                  summary.group.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypo.sectionTitle,
                ),
              ),
              if (summary.group.isAdmin(user.uid)) const AdminBadge(),
            ],
          ),
        ),
        GroupCard(
          summary: summary,
          onTap: () => pushPage(
            context,
            GroupDetailPageRoute(groupId: summary.group.id, user: user),
          ),
        ),
        const SizedBox(height: AppSpacing.l),
      ],
    ],
  );
}
