import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/widgets/loader/loading_screen.dart';
import 'package:memory_gifts/features/family/presentation/group_detail/cubit/group_detail_cubit.dart';
import 'package:memory_gifts/features/family/presentation/group_detail/cubit/group_detail_state.dart';
import 'package:memory_gifts/features/family/presentation/group_detail/widgets/group_detail_body.dart';
import 'package:memory_gifts/features/family/presentation/group_detail/widgets/group_hero.dart';
import 'package:memory_gifts/features/family/presentation/group_detail/widgets/rename_sheet.dart';
import 'package:memory_gifts/features/profile/domain/entities/app_user.dart';

class GroupDetailScreen extends StatelessWidget {
  const GroupDetailScreen({
    super.key,
    required this.state,
    required this.user,
    this.isLoading = false,
  });

  final GroupDetailLoaded state;
  final AppUser user;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<GroupDetailCubit>();
    final group = state.group;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: LoadingScreen(
        isActive: state.isLeaving,
        child: Scaffold(
          backgroundColor: AppColors.violet50,
          body: ListView(
            padding: const EdgeInsets.only(bottom: AppSpacing.xl),
            children: [
              GroupHero(
                group: group,
                people: state.people,
                uid: user.uid,
                isLoading: isLoading,
                onRename: group.isAdmin(user.uid) && !state.isBusy
                    ? Some(
                        () => showRenameSheet(
                          context,
                          current: group.name,
                          onSave: cubit.rename,
                        ),
                      )
                    : const None(),
              ),
              GroupDetailBody(state: state, user: user, isLoading: isLoading),
            ],
          ),
        ),
      ),
    );
  }
}
