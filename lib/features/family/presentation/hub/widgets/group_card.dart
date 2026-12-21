import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/family/presentation/hub/model/family_overview.dart';
import 'package:memory_gifts/features/family/presentation/hub/widgets/invite_code_panel.dart';
import 'package:memory_gifts/features/family/presentation/hub/widgets/member_stack.dart';
import 'package:memory_gifts/features/family/presentation/widgets/family_texts.dart';
import 'package:skeletonizer/skeletonizer.dart';

class GroupCard extends StatelessWidget {
  const GroupCard({super.key, required this.summary, required this.onTap});

  final GroupSummary summary;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Material(
    color: AppColors.white,
    shape: RoundedRectangleBorder(
      borderRadius: AppRadius.cardBorder,
      side: const BorderSide(color: AppColors.violet100, width: 1.5),
    ),
    clipBehavior: Clip.antiAlias,
    child: Padding(
      padding: const EdgeInsets.all(AppSpacing.m),
      child: Column(
        children: [
          InkWell(
            onTap: onTap,
            borderRadius: AppRadius.fieldBorder,
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.xs),
              child: Row(
                children: [
                  MemberStack(members: summary.members, count: summary.count),
                  const SizedBox(width: AppSpacing.m - 4),
                  Expanded(
                    child: Text(
                      membersLabel(summary.count),
                      style: GoogleFonts.inter(
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                        color: AppColors.ink,
                      ),
                    ),
                  ),
                  Skeleton.keep(
                    child: Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: AppColors.violet50,
                        borderRadius: AppRadius.fieldBorder,
                      ),
                      child: const Icon(
                        LucideIcons.chevronRight,
                        color: AppColors.violet600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.m - 4),
          InviteCodePanel(group: summary.group),
        ],
      ),
    ),
  );
}
