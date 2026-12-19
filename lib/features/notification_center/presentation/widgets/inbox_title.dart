import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/family/presentation/widgets/screen_title.dart';

class InboxTitle extends StatelessWidget {
  const InboxTitle({super.key, required this.onMarkAllRead});

  final Option<VoidCallback> onMarkAllRead;

  @override
  Widget build(BuildContext context) => Row(
    crossAxisAlignment: CrossAxisAlignment.end,
    children: [
      Expanded(child: ScreenTitle(title: t.notificationCenter.title)),
      ...onMarkAllRead.match(
        () => const <Widget>[],
        (markAll) => [
          TextButton(
            onPressed: markAll,
            style: TextButton.styleFrom(
              foregroundColor: AppColors.violet600,
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
              shape: RoundedRectangleBorder(
                borderRadius: AppRadius.fieldBorder,
              ),
            ),
            child: Text(
              t.notificationCenter.markAllRead,
              style: GoogleFonts.inter(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    ],
  );
}
