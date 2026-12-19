import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/family/presentation/hub/model/family_overview.dart';
import 'package:memory_gifts/features/family/presentation/hub/widgets/code_chip.dart';
import 'package:memory_gifts/features/family/presentation/hub/widgets/member_stack.dart';
import 'package:memory_gifts/features/family/presentation/widgets/family_texts.dart';
import 'package:memory_gifts/features/family/presentation/widgets/tap_card.dart';

class GroupCard extends StatelessWidget {
  const GroupCard({
    super.key,
    required this.summary,
    required this.uid,
    required this.onTap,
  });

  final GroupSummary summary;
  final String uid;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => TapCard(
    onTap: onTap,
    child: Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                summary.group.name,
                style: GoogleFonts.outfit(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: AppColors.ink,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                '${membersLabel(summary.count)} · ${summary.group.isAdmin(uid) ? t.family.roleAdmin : t.family.roleMember}',
                style: GoogleFonts.inter(fontSize: 15, color: AppColors.ink2),
              ),
              const SizedBox(height: AppSpacing.m - 2),
              Row(
                children: [
                  MemberStack(members: summary.members, count: summary.count),
                  const Spacer(),
                  CodeChip(code: summary.group.code),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(width: AppSpacing.s),
        const Icon(LucideIcons.chevronRight, color: AppColors.violet300),
      ],
    ),
  );
}
