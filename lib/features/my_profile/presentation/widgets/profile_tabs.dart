import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/my_profile/presentation/cubit/my_profile_cubit.dart';
import 'package:memory_gifts/features/my_profile/presentation/cubit/my_profile_state.dart';
import 'package:memory_gifts/features/my_profile/presentation/model/info_kind.dart';
import 'package:memory_gifts/features/my_profile/presentation/model/profile_tab.dart';
import 'package:memory_gifts/features/my_profile/presentation/model/profile_texts.dart';
import 'package:memory_gifts/features/my_profile/presentation/widgets/profile_tab_button.dart';

class ProfileTabs extends StatelessWidget {
  const ProfileTabs({super.key, required this.state});

  final MyProfileState state;

  bool _isSelected(ProfileTab tab) => tab == state.tab;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<MyProfileCubit>();
    return Container(
      padding: const EdgeInsets.all(AppSpacing.xs + 2),
      decoration: BoxDecoration(
        color: AppColors.violet100,
        borderRadius: AppRadius.cardBorder,
      ),
      child: Row(
        children: [
          Expanded(
            child: ProfileTabButton(
              label: t.myProfile.accountTab,
              isSelected: _isSelected(const AccountTab()),
              onTap: () => cubit.selectTab(const AccountTab()),
            ),
          ),
          Expanded(
            child: ProfileTabButton(
              label: t.myProfile.infoTab,
              badge: '${filledCount(state.usefulInfo)}/${InfoKind.all.length}',
              isSelected: _isSelected(const InfoTab()),
              onTap: () => cubit.selectTab(const InfoTab()),
            ),
          ),
        ],
      ),
    );
  }
}
