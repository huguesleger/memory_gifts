import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';
import 'package:memory_gifts/features/family/presentation/group_detail/model/group_members.dart';
import 'package:memory_gifts/features/family/presentation/hub/widgets/member_stack.dart';
import 'package:memory_gifts/features/family/presentation/widgets/family_texts.dart';
import 'package:memory_gifts/features/group/domain/entities/family_group.dart';
import 'package:memory_gifts/features/people/domain/entities/person.dart';

class GroupHeroSummary extends StatelessWidget {
  const GroupHeroSummary({
    super.key,
    required this.group,
    required this.people,
    required this.uid,
  });

  final FamilyGroup group;
  final List<Person> people;
  final String uid;

  @override
  Widget build(BuildContext context) {
    final count = group.memberIds.length + group.childIds.length;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          group.name,
          style: AppTypo.displayTitle.copyWith(color: AppColors.white),
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          group.isAdmin(uid)
              ? t.family.group.youAreAdminShort
              : t.family.group.youAreMember,
          style: GoogleFonts.inter(
            fontSize: 16,
            color: AppColors.white.withValues(alpha: 0.75),
          ),
        ),
        const SizedBox(height: AppSpacing.l),
        Row(
          spacing: AppSpacing.m - 4,
          children: [
            MemberStack(
              members: orderedMembers(group: group, people: people, uid: uid),
              count: count,
            ),
            Text(
              membersLabel(count),
              style: GoogleFonts.inter(
                fontSize: 17,
                fontWeight: FontWeight.w600,
                color: AppColors.white,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
