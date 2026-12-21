import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/family/presentation/group_detail/model/group_members.dart';
import 'package:memory_gifts/features/profile/domain/entities/birthday.dart';

class MemberBirthdayLine extends StatelessWidget {
  const MemberBirthdayLine({super.key, required this.birthday});

  final Birthday birthday;

  @override
  Widget build(BuildContext context) {
    final today = DateTime.now();
    final isSoon = isBirthdaySoon(birthday, today);
    final color = isSoon ? AppColors.apricotDark : AppColors.ink2;
    return Row(
      spacing: AppSpacing.s - 2,
      children: [
        Icon(LucideIcons.cake, size: 16, color: color),
        Flexible(
          child: Text(
            memberBirthdayLine(birthday, today),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.inter(
              fontSize: 15,
              fontWeight: isSoon ? FontWeight.w600 : FontWeight.w400,
              color: color,
            ),
          ),
        ),
      ],
    );
  }
}
