import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/auth/domain/entities/auth_user.dart';
import 'package:memory_gifts/features/my_profile/presentation/cubit/my_profile_cubit.dart';
import 'package:memory_gifts/features/my_profile/presentation/cubit/my_profile_state.dart';
import 'package:memory_gifts/features/my_profile/presentation/model/profile_tab.dart';
import 'package:memory_gifts/features/my_profile/presentation/widgets/account_tab_view.dart';
import 'package:memory_gifts/features/my_profile/presentation/widgets/info/info_tab_view.dart';
import 'package:memory_gifts/features/my_profile/presentation/widgets/profile_hero.dart';
import 'package:memory_gifts/features/my_profile/presentation/widgets/profile_tabs.dart';
import 'package:memory_gifts/features/my_profile/presentation/widgets/save_profile_bar.dart';

class MyProfileScreen extends StatelessWidget {
  const MyProfileScreen({
    super.key,
    required this.state,
    required this.account,
  });

  final MyProfileState state;
  final Option<AuthUser> account;

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppColors.violet50,
    body: ListView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      padding: const EdgeInsets.only(bottom: AppSpacing.l),
      children: [
        ProfileHero(state: state),
        Padding(
          padding: AppSpacing.paddingHorizontal,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ProfileTabs(state: state),
              const SizedBox(height: AppSpacing.l),
              switch (state.tab) {
                AccountTab() => AccountTabView(state: state, account: account),
                InfoTab() => InfoTabView(info: state.usefulInfo),
              },
            ],
          ),
        ),
      ],
    ),
    bottomNavigationBar: switch (state.tab) {
      AccountTab() => SaveProfileBar(
        isSaving: state.isSaving,
        onSave: context.read<MyProfileCubit>().save,
      ),
      InfoTab() => null,
    },
  );
}
