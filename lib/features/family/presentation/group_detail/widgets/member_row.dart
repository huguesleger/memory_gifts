import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/widgets/avatar/person_avatar.dart';
import 'package:memory_gifts/features/family/presentation/group_detail/widgets/member_badge.dart';
import 'package:memory_gifts/features/family/presentation/group_detail/widgets/member_birthday_line.dart';
import 'package:memory_gifts/features/family/presentation/group_detail/widgets/member_name_line.dart';
import 'package:memory_gifts/features/people/domain/entities/person.dart';

class MemberRow extends StatelessWidget {
  const MemberRow({
    super.key,
    required this.member,
    required this.index,
    required this.counts,
    required this.isMe,
    required this.isAdmin,
    required this.onTap,
    required this.onLongPress,
  });

  final Person member;
  final int index;
  final List<String> counts;
  final bool isMe;
  final bool isAdmin;
  final VoidCallback onTap;
  final Option<VoidCallback> onLongPress;

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    onLongPress: onLongPress.toNullable(),
    child: Padding(
      padding: const EdgeInsets.fromLTRB(18, 18, 14, 18),
      child: Row(
        children: [
          PersonAvatar(
            initial: member.initial,
            photoUrl: member.photoUrl,
            size: 56,
            background: PersonAvatar.palette[index % 4].$1,
            foreground: PersonAvatar.palette[index % 4].$2,
          ),
          const SizedBox(width: AppSpacing.m),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: AppSpacing.xs,
              children: [
                MemberNameLine(member: member, isMe: isMe, isAdmin: isAdmin),
                ...member.birthday.match(
                  () => const <Widget>[],
                  (birthday) => [MemberBirthdayLine(birthday: birthday)],
                ),
                if (counts.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: AppSpacing.xs),
                    child: Wrap(
                      spacing: AppSpacing.s,
                      runSpacing: AppSpacing.xs,
                      children: [
                        for (final (position, label) in counts.indexed)
                          MemberBadge(
                            label: label,
                            background: position == 0
                                ? AppColors.violet100
                                : AppColors.apricotLight,
                            foreground: position == 0
                                ? AppColors.violet700
                                : AppColors.apricotDark,
                          ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
          const Icon(LucideIcons.chevronRight, color: AppColors.violet300),
        ],
      ),
    ),
  );
}
