import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/family/presentation/group_detail/widgets/code_actions.dart';
import 'package:memory_gifts/features/group/domain/entities/family_group.dart';
import 'package:memory_gifts/features/group_setup/presentation/group_ready/widgets/code_tile.dart';

class GroupCodePanel extends StatelessWidget {
  const GroupCodePanel({
    super.key,
    required this.group,
    required this.onRegenerate,
  });

  final FamilyGroup group;
  final Option<VoidCallback> onRegenerate;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.fromLTRB(18, AppSpacing.s, 18, 18),
    decoration: BoxDecoration(
      color: AppColors.violet100,
      borderRadius: AppRadius.cardBorder,
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 44,
          child: Row(
            children: [
              Expanded(
                child: Text(
                  t.family.group.codeTitle,
                  style: GoogleFonts.inter(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: AppColors.violet700,
                  ),
                ),
              ),
              ...onRegenerate.match(
                () => const <Widget>[],
                (regenerate) => [
                  IconButton(
                    tooltip: t.family.group.regenerate,
                    onPressed: regenerate,
                    color: AppColors.violet700,
                    icon: const Icon(LucideIcons.refreshCw, size: 20),
                  ),
                ],
              ),
            ],
          ),
        ),
        Row(
          spacing: AppSpacing.s,
          children: [
            for (final character in group.code.characters)
              Expanded(child: CodeTile(character: character)),
          ],
        ),
        const SizedBox(height: AppSpacing.m),
        CodeActions(group: group),
        const SizedBox(height: AppSpacing.m - 2),
        Text(
          t.family.group.codeHint,
          style: GoogleFonts.inter(
            fontSize: 14,
            height: 1.4,
            color: AppColors.violet700,
          ),
        ),
      ],
    ),
  );
}
