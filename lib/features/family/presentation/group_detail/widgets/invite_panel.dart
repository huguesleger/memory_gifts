import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_button.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';
import 'package:memory_gifts/features/family/presentation/group_detail/widgets/invite_code_field.dart';
import 'package:memory_gifts/features/group/domain/entities/family_group.dart';
import 'package:share_plus/share_plus.dart';

class InvitePanel extends StatelessWidget {
  const InvitePanel({super.key, required this.group});

  final FamilyGroup group;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(AppSpacing.l - 4),
    decoration: BoxDecoration(
      color: AppColors.violet100,
      borderRadius: AppRadius.cardBorder,
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          t.family.group.missingTitle,
          style: AppTypo.sectionTitle.copyWith(fontSize: 18),
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          t.family.group.missingBody,
          style: GoogleFonts.inter(fontSize: 15, color: AppColors.violet600),
        ),
        const SizedBox(height: AppSpacing.m),
        Row(
          spacing: AppSpacing.m - 4,
          children: [
            Expanded(child: InviteCodeField(code: group.code)),
            AppButton.primary(
              label: t.family.group.invite,
              icon: const Some(Icon(LucideIcons.share, size: 20)),
              isExpanded: false,
              onPressed: Some(_share),
            ),
          ],
        ),
      ],
    ),
  );

  Future<void> _share() => SharePlus.instance.share(
    ShareParams(
      text: t.family.group.shareMessage(name: group.name, code: group.code),
    ),
  );
}
