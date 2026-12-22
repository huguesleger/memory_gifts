import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/my_profile/presentation/cubit/my_profile_state.dart';
import 'package:memory_gifts/features/my_profile/presentation/model/profile_texts.dart';

class HeroIdentity extends StatelessWidget {
  const HeroIdentity({super.key, required this.state});

  final MyProfileState state;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    spacing: AppSpacing.xs,
    children: [
      Text(
        state.displayName.trim(),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: GoogleFonts.outfit(
          fontSize: 30,
          fontWeight: FontWeight.w700,
          color: AppColors.white,
        ),
      ),
      ...state.birthday.match(
        () => const <Widget>[],
        (date) => [
          Text(
            birthdayLine(date),
            style: GoogleFonts.inter(
              fontSize: 15,
              color: AppColors.white.withValues(alpha: 0.78),
            ),
          ),
        ],
      ),
    ],
  );
}
