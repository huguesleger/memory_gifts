import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/widgets/avatar/person_avatar.dart';
import 'package:memory_gifts/features/people/domain/entities/person.dart';

class PersonIdentity extends StatelessWidget {
  const PersonIdentity({
    super.key,
    required this.person,
    required this.details,
  });

  final Person person;
  final String details;

  @override
  Widget build(BuildContext context) {
    final detailsColor = AppColors.white.withValues(alpha: 0.82);
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(5),
          decoration: const BoxDecoration(
            color: AppColors.apricotLight,
            shape: BoxShape.circle,
          ),
          child: PersonAvatar(
            initial: person.initial,
            photoUrl: person.photoUrl,
            size: 78,
            background: AppColors.apricot,
            foreground: AppColors.violet700,
          ),
        ),
        const SizedBox(width: AppSpacing.m + 2),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                person.displayName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.outfit(
                  fontSize: 32,
                  fontWeight: FontWeight.w600,
                  color: AppColors.white,
                ),
              ),
              if (details.isNotEmpty)
                Row(
                  children: [
                    Icon(
                      Icons.calendar_today_outlined,
                      size: 17,
                      color: detailsColor,
                    ),
                    const SizedBox(width: AppSpacing.s),
                    Expanded(
                      child: Text(
                        details,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.inter(
                          fontSize: 16,
                          color: detailsColor,
                        ),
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
}
