import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/widgets/avatar/person_avatar.dart';
import 'package:memory_gifts/features/family/presentation/group_detail/widgets/member_badge.dart';
import 'package:memory_gifts/features/people/domain/entities/person.dart';

class MemberRow extends StatelessWidget {
  const MemberRow({
    super.key,
    required this.member,
    required this.index,
    required this.details,
    required this.isMe,
    required this.isAdmin,
    required this.onTap,
  });

  final Person member;
  final int index;
  final String details;
  final bool isMe;
  final bool isAdmin;
  final Option<VoidCallback> onTap;

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap.toNullable(),
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
      child: Row(
        children: [
          PersonAvatar(
            initial: member.initial,
            photoUrl: member.photoUrl,
            size: 48,
            background: isMe
                ? AppColors.apricot
                : PersonAvatar.palette[index % 4].$1,
            foreground: isMe
                ? AppColors.violet700
                : PersonAvatar.palette[index % 4].$2,
          ),
          const SizedBox(width: AppSpacing.m - 2),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isMe
                      ? t.family.group.you(name: member.displayName)
                      : member.displayName,
                  style: GoogleFonts.inter(
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                    color: AppColors.ink,
                  ),
                ),
                if (details.isNotEmpty)
                  Text(
                    details,
                    style: GoogleFonts.inter(
                      fontSize: 14.5,
                      color: AppColors.ink2,
                    ),
                  ),
              ],
            ),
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
      ),
    ),
  );
}
