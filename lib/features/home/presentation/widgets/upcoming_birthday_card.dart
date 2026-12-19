import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';
import 'package:memory_gifts/core/widgets/avatar/person_avatar.dart';
import 'package:memory_gifts/core/widgets/feedback/show_info.dart';
import 'package:memory_gifts/features/home/presentation/model/upcoming_birthday.dart';
import 'package:memory_gifts/features/home/presentation/widgets/birthday_texts.dart';

class UpcomingBirthdayCard extends StatelessWidget {
  const UpcomingBirthdayCard({
    super.key,
    required this.birthday,
    required this.colors,
  });

  final UpcomingBirthday birthday;
  final (Color, Color) colors;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: 140,
    child: Material(
      color: AppColors.white,
      borderRadius: AppRadius.cardBorder,
      child: InkWell(
        borderRadius: AppRadius.cardBorder,
        // TODO: ouvrir la fiche de la personne.
        onTap: () => showInfo(context, t.shell.comingSoon),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.m),
          child: Column(
            children: [
              PersonAvatar(
                initial: birthday.person.initial,
                photoUrl: birthday.person.photoUrl,
                size: 56,
                background: colors.$1,
                foreground: colors.$2,
              ),
              const SizedBox(height: AppSpacing.s + 2),
              Text(
                birthday.isMe ? t.home.me : birthday.person.displayName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTypo.itemTitle,
              ),
              const SizedBox(height: 2),
              Text(daysLeftLabel(birthday.daysLeft), style: AppTypo.body),
              const Spacer(),
              ...birthday.availableIdeas.match(
                () => const <Widget>[],
                (count) => [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.s + 2,
                      vertical: AppSpacing.xs,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.violet100,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      shortIdeasLabel(count),
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppColors.violet700,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
