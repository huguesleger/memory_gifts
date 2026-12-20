import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/widgets/skeleton/app_skeletonizer.dart';
import 'package:memory_gifts/core/util/navigation/app_navigator.dart';
import 'package:memory_gifts/features/family/presentation/child_form/open_child_form.dart';
import 'package:memory_gifts/features/family/presentation/hub/cubit/family_cubit.dart';
import 'package:memory_gifts/features/family/presentation/hub/model/family_overview.dart';
import 'package:memory_gifts/features/family/presentation/hub/widgets/children_card.dart';
import 'package:memory_gifts/features/family/presentation/hub/widgets/groups_section.dart';
import 'package:memory_gifts/features/family/presentation/hub/widgets/join_group_button.dart';
import 'package:memory_gifts/features/family/presentation/hub/widgets/join_or_create_sheet.dart';
import 'package:memory_gifts/features/family/presentation/hub/widgets/profile_card.dart';
import 'package:memory_gifts/features/family/presentation/hub/widgets/section_title.dart';
import 'package:memory_gifts/features/family/presentation/hub/widgets/settings_card.dart';
import 'package:memory_gifts/features/family/presentation/notification_settings/notification_settings_page_route.dart';
import 'package:memory_gifts/features/family/presentation/widgets/screen_title.dart';
import 'package:memory_gifts/features/family/presentation/hub/widgets/open_my_profile.dart';
import 'package:memory_gifts/features/profile/domain/entities/app_user.dart';
import 'package:memory_gifts/features/session/presentation/cubit/session_cubit.dart';

class FamilyScreen extends StatelessWidget {
  const FamilyScreen({
    super.key,
    required this.user,
    required this.overview,
    this.isLoading = false,
  });

  static const double _bottomBarSpace = 120;

  final AppUser user;
  final FamilyOverview overview;
  final bool isLoading;

  @override
  Widget build(BuildContext context) => ColoredBox(
    color: AppColors.violet50,
    child: SafeArea(
      bottom: false,
      child: RefreshIndicator(
        onRefresh: context.read<FamilyCubit>().refreshPeople,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(
            20,
            AppSpacing.xl,
            20,
            _bottomBarSpace,
          ),
          children: [
            ScreenTitle(title: t.family.title),
            const SizedBox(height: AppSpacing.l),
            ProfileCard(
              user: user,
              onTap: () => openMyProfile(context, user: user),
            ),
            SectionTitle(title: t.family.groupsTitle),
            AppSkeletonizer(
              enabled: isLoading,
              child: GroupsSection(groups: overview.groups, uid: user.uid),
            ),
            JoinGroupButton(onTap: () => showJoinOrCreateSheet(context)),
            SectionTitle(title: t.family.childrenTitle),
            AppSkeletonizer(
              enabled: isLoading,
              child: ChildrenCard(
                children: overview.children,
                onOpen: (summary) => openChildForm(
                  context,
                  user: user,
                  editing: Some(summary.child),
                ),
                onAdd: () =>
                    openChildForm(context, user: user, editing: const None()),
              ),
            ),
            SectionTitle(title: t.family.settingsTitle),
            SettingsCard(
              activeNotifications: [
                user.remindersEnabled,
                user.reservationAlertsEnabled,
                user.newMemberAlertsEnabled,
              ].where((enabled) => enabled).length,
              onNotifications: () =>
                  pushPage(context, const NotificationSettingsPageRoute()),
              onSignOut: context.read<SessionCubit>().signOut,
            ),
          ],
        ),
      ),
    ),
  );
}
