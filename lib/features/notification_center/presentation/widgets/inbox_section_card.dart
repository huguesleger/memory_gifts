import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/check_list_card.dart';
import 'package:memory_gifts/features/notification_center/presentation/model/inbox_section.dart';
import 'package:memory_gifts/features/notification_center/presentation/widgets/notification_tile.dart';
import 'package:memory_gifts/features/notifications/domain/entities/app_notification.dart';

class InboxSectionCard extends StatelessWidget {
  const InboxSectionCard({
    super.key,
    required this.section,
    required this.now,
    required this.onOpen,
  });

  final InboxSection section;
  final DateTime now;
  final ValueChanged<AppNotification> onOpen;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Padding(
        padding: const EdgeInsets.only(left: 4),
        child: Text(
          section.period.label,
          style: GoogleFonts.inter(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: AppColors.ink2,
          ),
        ),
      ),
      const SizedBox(height: AppSpacing.s),
      CheckListCard(
        rows: [
          for (final notification in section.notifications)
            NotificationTile(
              notification: notification,
              now: now,
              onTap: () => onOpen(notification),
            ),
        ],
      ),
    ],
  );
}
