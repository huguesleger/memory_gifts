import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/gift_form/presentation/open_gift_form.dart';
import 'package:memory_gifts/features/home/presentation/model/upcoming_birthday.dart';
import 'package:memory_gifts/features/home/presentation/widgets/birthday_texts.dart';
import 'package:memory_gifts/features/home/presentation/widgets/highlight_card.dart';

class NoIdeaCard extends StatelessWidget {
  const NoIdeaCard({super.key, required this.birthday});

  final UpcomingBirthday birthday;

  @override
  Widget build(BuildContext context) {
    void add() => openGiftForm(context, recipientId: Some(birthday.person.id));
    return HighlightCard(
      icon: LucideIcons.gift,
      iconBackground: AppColors.pinkLight,
      iconColor: AppColors.pinkDark,
      date: birthday.person.birthday.match(() => '', birthdayDateLabel),
      title: t.home.noIdeaTitle(name: birthday.person.displayName),
      subtitle: t.home.noIdeaHint,
      footer: Row(
        spacing: AppSpacing.xs + 2,
        children: [
          const Icon(LucideIcons.plus, size: 18, color: AppColors.violet600),
          Text(
            t.home.add,
            style: GoogleFonts.inter(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: AppColors.violet600,
            ),
          ),
        ],
      ),
      onTap: add,
    );
  }
}
