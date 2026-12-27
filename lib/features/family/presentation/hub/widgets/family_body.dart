import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/util/navigation/app_navigator.dart';
import 'package:memory_gifts/core/widgets/skeleton/app_skeletonizer.dart';
import 'package:memory_gifts/features/family/presentation/child_form/open_child_form.dart';
import 'package:memory_gifts/features/family/presentation/hub/model/family_overview.dart';
import 'package:memory_gifts/features/family/presentation/hub/widgets/children_card.dart';
import 'package:memory_gifts/features/family/presentation/hub/widgets/groups_section.dart';
import 'package:memory_gifts/features/family/presentation/hub/widgets/join_group_button.dart';
import 'package:memory_gifts/features/family/presentation/hub/widgets/join_or_create_sheet.dart';
import 'package:memory_gifts/features/family/presentation/hub/widgets/section_title.dart';
import 'package:memory_gifts/features/family/presentation/hub/widgets/settings_card.dart';
import 'package:memory_gifts/features/family/presentation/notification_settings/notification_settings_page_route.dart';
import 'package:memory_gifts/features/profile/domain/entities/app_user.dart';
import 'package:memory_gifts/features/session/presentation/cubit/session_cubit.dart';

class FamilyBody extends StatelessWidget {
  const FamilyBody({
    super.key,
    required this.user,
    required this.overview,
    required this.isLoading,
  });

  final AppUser user;
  final FamilyOverview overview;
  final bool isLoading;

  @override
  Widget build(BuildContext context) => Transform.translate(
    offset: const Offset(0, -AppRadius.hero),
    child: Container(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.page,
        AppSpacing.xl,
        AppSpacing.page,
        0,
      ),
      decoration: const BoxDecoration(
        color: AppColors.violet50,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppRadius.hero),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AppSkeletonizer(
            enabled: isLoading,
            child: GroupsSection(groups: overview.groups, user: user),
          ),
          JoinGroupButton(
            hasGroups: overview.groups.isNotEmpty,
            onTap: () => showJoinOrCreateSheet(context),
          ),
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
  );
}
