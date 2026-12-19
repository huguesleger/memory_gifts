import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/family/presentation/hub/widgets/icon_square.dart';
import 'package:memory_gifts/features/notification_center/presentation/model/inbox_section.dart';
import 'package:memory_gifts/features/notification_center/presentation/model/kind_style.dart';
import 'package:memory_gifts/features/notifications/domain/entities/app_notification.dart';

class NotificationTile extends StatelessWidget {
  const NotificationTile({
    super.key,
    required this.notification,
    required this.now,
    required this.onTap,
  });

  final AppNotification notification;
  final DateTime now;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final style = kindStyle(notification.message.kind);
    return Material(
      color: notification.read ? AppColors.white : AppColors.violet50,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              IconSquare(
                icon: style.icon,
                background: style.background,
                foreground: style.foreground,
              ),
              const SizedBox(width: AppSpacing.m - 4),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      notification.message.title,
                      style: GoogleFonts.inter(
                        fontSize: 15.5,
                        height: 1.3,
                        fontWeight: FontWeight.w600,
                        color: AppColors.ink,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      notification.message.body,
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        height: 1.35,
                        color: AppColors.ink2,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.s),
              Text(
                timeLabel(notification.createdAt, now),
                style: GoogleFonts.inter(fontSize: 12.5, color: AppColors.ink2),
              ),
              SizedBox(
                width: 22,
                child: notification.read
                    ? const SizedBox.shrink()
                    : Padding(
                        padding: const EdgeInsets.only(top: 4, left: 10),
                        child: Semantics(
                          label: t.notificationCenter.unread,
                          child: const DecoratedBox(
                            decoration: BoxDecoration(
                              color: AppColors.violet600,
                              shape: BoxShape.circle,
                            ),
                            child: SizedBox.square(dimension: 9),
                          ),
                        ),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
