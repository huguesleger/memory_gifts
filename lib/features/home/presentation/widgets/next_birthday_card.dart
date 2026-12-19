import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_button.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/widgets/feedback/show_info.dart';
import 'package:memory_gifts/features/home/presentation/model/upcoming_birthday.dart';
import 'package:memory_gifts/features/home/presentation/widgets/next_birthday_texts.dart';
import 'package:memory_gifts/features/shell/presentation/cubit/app_tab.dart';
import 'package:memory_gifts/features/shell/presentation/cubit/shell_cubit.dart';

class NextBirthdayCard extends StatelessWidget {
  const NextBirthdayCard({super.key, required this.birthday});

  final UpcomingBirthday birthday;

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: AppColors.violet600,
        borderRadius: AppRadius.heroBorder,
      ),
      child: Stack(
        children: [
          Positioned(
            top: AppSpacing.s,
            right: -AppSpacing.s,
            child: Image.asset(
              'assets/illustrations/welcome_family.png',
              width: 136,
              excludeFromSemantics: true,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(AppSpacing.l - 2),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                NextBirthdayTexts(birthday: birthday),
                const SizedBox(height: AppSpacing.m),
                AppButton.light(
                  label: birthday.isMe ? t.home.seeWishes : t.home.seeIdeas,
                  onPressed: Some(
                    birthday.isMe
                        ? () => context.read<ShellCubit>().select(
                            const WishesTab(),
                          )
                        // TODO: ouvrir la fiche de la personne.
                        : () => showInfo(context, t.shell.comingSoon),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
