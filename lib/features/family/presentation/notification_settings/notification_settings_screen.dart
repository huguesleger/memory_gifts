import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/widgets/navigation/back_square_button.dart';
import 'package:memory_gifts/features/family/presentation/notification_settings/cubit/notification_settings_cubit.dart';
import 'package:memory_gifts/features/family/presentation/notification_settings/widgets/settings_info.dart';
import 'package:memory_gifts/features/family/presentation/notification_settings/widgets/switch_row.dart';
import 'package:memory_gifts/features/family/presentation/widgets/screen_title.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/check_list_card.dart';
import 'package:memory_gifts/features/profile/domain/entities/app_user.dart';
import 'package:memory_gifts/features/profile/domain/entities/notification_setting.dart';

class NotificationSettingsScreen extends StatelessWidget {
  const NotificationSettingsScreen({super.key, required this.user});

  final AppUser user;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<NotificationSettingsCubit>();
    SwitchRow row(NotificationSetting setting, bool value) => SwitchRow(
      title: switch (setting) {
        ReminderSetting() => t.family.settings.reminders,
        ReservationSetting() => t.family.settings.reservations,
        NewMemberSetting() => t.family.settings.newMembers,
      },
      subtitle: switch (setting) {
        ReminderSetting() => t.family.settings.remindersHint,
        ReservationSetting() => t.family.settings.reservationsHint,
        NewMemberSetting() => t.family.settings.newMembersHint,
      },
      value: value,
      onChanged: (enabled) => cubit.toggle(setting, enabled),
    );
    return Scaffold(
      backgroundColor: AppColors.violet50,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.page,
            AppSpacing.s,
            AppSpacing.page,
            AppSpacing.xl,
          ),
          children: [
            const Align(
              alignment: Alignment.centerLeft,
              child: BackSquareButton(),
            ),
            const SizedBox(height: AppSpacing.m),
            ScreenTitle(
              title: t.family.settings.title,
              subtitle: Some(t.family.settings.subtitle),
            ),
            const SizedBox(height: AppSpacing.l),
            CheckListCard(
              rows: [
                row(const ReminderSetting(), user.remindersEnabled),
                row(const ReservationSetting(), user.reservationAlertsEnabled),
                row(const NewMemberSetting(), user.newMemberAlertsEnabled),
              ],
            ),
            const SizedBox(height: AppSpacing.m),
            const SettingsInfo(),
          ],
        ),
      ),
    );
  }
}
