import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_button.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/widgets/navigation/square_icon_button.dart';
import 'package:memory_gifts/features/family/presentation/hub/widgets/code_chip.dart';
import 'package:memory_gifts/features/group/domain/entities/family_group.dart';
import 'package:share_plus/share_plus.dart';

class InviteCodePanel extends StatelessWidget {
  const InviteCodePanel({super.key, required this.group});

  final FamilyGroup group;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.fromLTRB(18, 12, 12, 12),
    decoration: BoxDecoration(
      color: AppColors.violet50,
      borderRadius: AppRadius.fieldBorder,
    ),
    child: Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                t.family.inviteCode,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.inter(fontSize: 13, color: AppColors.ink2),
              ),
              FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: Text(
                  group.code,
                  maxLines: 1,
                  style: GoogleFonts.inter(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 3,
                    color: AppColors.ink,
                  ),
                ),
              ),
            ],
          ),
        ),
        SquareIconButton(
          icon: LucideIcons.copy,
          tooltip: t.family.copyCode(code: group.code),
          foreground: AppColors.violet600,
          border: Colors.transparent,
          onTap: () => copyCode(context, group.code),
        ),
        const SizedBox(width: AppSpacing.s),
        AppButton.primary(
          label: t.family.invite,
          icon: const Some(Icon(LucideIcons.share, size: 20)),
          isExpanded: false,
          onPressed: Some(_share),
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
