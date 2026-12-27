import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';
import 'package:memory_gifts/core/widgets/skeleton/app_skeletonizer.dart';
import 'package:memory_gifts/features/notification_center/presentation/cubit/inbox_cubit.dart';
import 'package:memory_gifts/features/notification_center/presentation/cubit/inbox_state.dart';
import 'package:memory_gifts/features/notification_center/presentation/model/inbox_bones.dart';
import 'package:memory_gifts/features/notification_center/presentation/model/inbox_section.dart';
import 'package:memory_gifts/features/notification_center/presentation/open_notification_target.dart';
import 'package:memory_gifts/features/notification_center/presentation/widgets/inbox_empty.dart';
import 'package:memory_gifts/features/notification_center/presentation/widgets/inbox_header.dart';
import 'package:memory_gifts/features/notification_center/presentation/widgets/inbox_section_card.dart';
import 'package:memory_gifts/features/notification_center/presentation/widgets/inbox_title.dart';
import 'package:memory_gifts/features/notifications/domain/entities/app_notification.dart';
import 'package:memory_gifts/features/profile/domain/entities/app_user.dart';

class NotificationCenterScreen extends StatelessWidget {
  const NotificationCenterScreen({
    super.key,
    required this.user,
    required this.state,
  });

  final AppUser user;
  final InboxState state;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<InboxCubit>();
    final now = DateTime.now();
    void open(AppNotification notification) {
      cubit.markRead(notification.id);
      openNotificationTarget(user, notification.message.target);
    }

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
            const InboxHeader(),
            const SizedBox(height: AppSpacing.l),
            InboxTitle(
              onMarkAllRead: state.unreadCount > 0
                  ? Some(cubit.markAllRead)
                  : const None(),
            ),
            const SizedBox(height: AppSpacing.l),
            ...switch (state) {
              InboxLoading() => [
                AppSkeletonizer(
                  enabled: true,
                  child: InboxSectionCard(
                    section: inboxSections(inboxBones(now), now).first,
                    now: now,
                    onOpen: (_) {},
                  ),
                ),
              ],
              InboxFailed() => const <Widget>[],
              InboxLoaded(:final notifications) when notifications.isEmpty =>
                const [InboxEmpty()],
              InboxLoaded(:final notifications) => [
                for (final section in inboxSections(notifications, now)) ...[
                  InboxSectionCard(section: section, now: now, onOpen: open),
                  const SizedBox(height: AppSpacing.l),
                ],
                Text(
                  t.notificationCenter.retention,
                  style: AppTypo.body.copyWith(fontSize: 14),
                  textAlign: TextAlign.center,
                ),
              ],
            },
          ],
        ),
      ),
    );
  }
}
