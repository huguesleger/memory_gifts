import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/widgets/avatar/person_avatar.dart';
import 'package:memory_gifts/features/birthdays/presentation/widgets/name_tag.dart';
import 'package:memory_gifts/features/people/domain/entities/person.dart';
import 'package:memory_gifts/features/person/presentation/model/person_texts.dart';

class PersonHeroIdentity extends StatelessWidget {
  const PersonHeroIdentity({super.key, required this.person});

  final Person person;

  @override
  Widget build(BuildContext context) => Row(
    spacing: AppSpacing.l - 4,
    children: [
      Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: AppColors.white.withValues(alpha: 0.7),
          shape: BoxShape.circle,
        ),
        child: PersonAvatar(
          initial: person.initial,
          photoUrl: person.photoUrl,
          size: 84,
          background: AppColors.mint,
          foreground: AppColors.mintDark,
        ),
      ),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: AppSpacing.xs,
          children: [
            Wrap(
              spacing: AppSpacing.s + 2,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(
                  firstName(person.displayName),
                  style: GoogleFonts.outfit(
                    fontSize: 34,
                    fontWeight: FontWeight.w600,
                    color: AppColors.white,
                  ),
                ),
                if (person.isChild)
                  NameTag(
                    label: t.person.childTag,
                    background: AppColors.white.withValues(alpha: 0.2),
                    foreground: AppColors.white,
                  ),
              ],
            ),
            ...birthdayLine(person, DateTime.now()).match(
              () => const <Widget>[],
              (line) => [
                Text(
                  line,
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    color: AppColors.white.withValues(alpha: 0.82),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    ],
  );
}
