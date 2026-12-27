import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/widgets/navigation/back_square_button.dart';
import 'package:memory_gifts/features/my_profile/presentation/cubit/my_profile_cubit.dart';
import 'package:memory_gifts/features/my_profile/presentation/cubit/my_profile_state.dart';
import 'package:memory_gifts/features/my_profile/presentation/widgets/hero_avatar.dart';
import 'package:memory_gifts/features/my_profile/presentation/widgets/hero_identity.dart';
import 'package:memory_gifts/features/my_profile/presentation/widgets/photo_options_sheet.dart';

class ProfileHero extends StatelessWidget {
  const ProfileHero({super.key, required this.state});

  final MyProfileState state;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<MyProfileCubit>();
    return ColoredBox(
      color: AppColors.violet600,
      child: Column(
        children: [
          SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.page,
                AppSpacing.m,
                AppSpacing.page,
                0,
              ),
              child: Column(
                children: [
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      const Align(
                        alignment: Alignment.centerLeft,
                        child: BackSquareButton(isOnColor: true),
                      ),
                      Text(
                        t.myProfile.title,
                        style: GoogleFonts.outfit(
                          fontSize: 22,
                          fontWeight: FontWeight.w600,
                          color: AppColors.white,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.l),
                  Row(
                    spacing: AppSpacing.m + 4,
                    children: [
                      HeroAvatar(
                        state: state,
                        onTap: () => showPhotoOptionsSheet(
                          context,
                          canRemove: state.hasPhoto,
                          onPick: cubit.pickPhoto,
                          onRemove: cubit.removePhoto,
                        ),
                      ),
                      Expanded(child: HeroIdentity(state: state)),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.l + 4),
          Container(
            height: AppRadius.hero,
            decoration: BoxDecoration(
              color: AppColors.violet50,
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(AppRadius.hero),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
