import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/home/presentation/model/upcoming_birthday.dart';
import 'package:memory_gifts/features/home/presentation/widgets/birthday_texts.dart';
import 'package:memory_gifts/features/home/presentation/widgets/days_left_chip.dart';

class NextBirthdayTexts extends StatelessWidget {
  const NextBirthdayTexts({super.key, required this.birthday});

  final UpcomingBirthday birthday;

  @override
  Widget build(BuildContext context) {
    final white70 = AppColors.white.withValues(alpha: 0.78);
    return Padding(
      padding: const EdgeInsets.only(right: 116),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            t.home.nextBirthday,
            style: GoogleFonts.inter(fontSize: 14, color: white70),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            birthday.isMe ? t.home.myBirthday : birthday.person.displayName,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.outfit(
              fontSize: 28,
              fontWeight: FontWeight.w600,
              color: AppColors.white,
              height: 1.15,
            ),
          ),
          const SizedBox(height: AppSpacing.s + 2),
          DaysLeftChip(daysLeft: birthday.daysLeft),
          const SizedBox(height: AppSpacing.s + 2),
          Text(
            birthday.availableIdeas.match(
              () => t.home.myBirthdayHint,
              availableIdeasLabel,
            ),
            style: GoogleFonts.inter(fontSize: 14, color: white70),
          ),
        ],
      ),
    );
  }
}
