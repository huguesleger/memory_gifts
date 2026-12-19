import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/family/presentation/hub/widgets/icon_square.dart';
import 'package:memory_gifts/features/notification_center/presentation/model/kind_style.dart';
import 'package:memory_gifts/features/notifications/domain/entities/app_notification.dart';

class PushBanner extends StatelessWidget {
  const PushBanner({super.key, required this.message, required this.onOpen});

  final PushMessage message;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final style = kindStyle(message.kind);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.m - 4),
      child: Material(
        color: AppColors.ink,
        elevation: 8,
        shadowColor: AppColors.ink.withValues(alpha: 0.4),
        shape: RoundedRectangleBorder(borderRadius: AppRadius.cardBorder),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onOpen,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 8, 14),
            child: Row(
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
                        message.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.inter(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: AppColors.white,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        message.body,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.inter(
                          fontSize: 13.5,
                          color: AppColors.violet100,
                        ),
                      ),
                    ],
                  ),
                ),
                TextButton(
                  onPressed: onOpen,
                  style: TextButton.styleFrom(
                    foregroundColor: AppColors.apricot,
                    shape: RoundedRectangleBorder(
                      borderRadius: AppRadius.fieldBorder,
                    ),
                  ),
                  child: Text(
                    t.notificationCenter.see,
                    style: GoogleFonts.inter(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
