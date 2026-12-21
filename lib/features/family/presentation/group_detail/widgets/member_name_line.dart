import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';
import 'package:memory_gifts/features/family/presentation/group_detail/widgets/member_badge.dart';
import 'package:memory_gifts/features/people/domain/entities/person.dart';

class MemberNameLine extends StatelessWidget {
  const MemberNameLine({
    super.key,
    required this.member,
    required this.isMe,
    required this.isAdmin,
  });

  final Person member;
  final bool isMe;
  final bool isAdmin;

  @override
  Widget build(BuildContext context) => Wrap(
    spacing: AppSpacing.s,
    runSpacing: AppSpacing.xs,
    crossAxisAlignment: WrapCrossAlignment.center,
    children: [
      Text(
        isMe
            ? t.family.group.you(name: member.displayName)
            : member.displayName,
        style: AppTypo.sectionTitle.copyWith(fontSize: 18),
      ),
      if (isAdmin)
        MemberBadge(
          label: t.family.group.admin,
          icon: const Some(LucideIcons.crown),
          background: AppColors.apricotLight,
          foreground: AppColors.apricotDark,
        ),
      if (member.isChild)
        MemberBadge(
          label: t.family.group.child,
          background: AppColors.mint,
          foreground: AppColors.mintDark,
        ),
    ],
  );
}
