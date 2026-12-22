import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';
import 'package:memory_gifts/core/widgets/dashed/dashed_border_painter.dart';
import 'package:memory_gifts/features/birthdays/presentation/model/birthday_entry.dart';
import 'package:memory_gifts/features/birthdays/presentation/widgets/birthday_texts.dart';
import 'package:memory_gifts/features/birthdays/presentation/widgets/countdown_ring.dart';

class BirthdayTileFrame extends StatelessWidget {
  const BirthdayTileFrame({
    super.key,
    required this.entry,
    required this.accent,
    required this.track,
    required this.avatar,
    required this.details,
    required this.onTap,
    this.isDashed = false,
  });

  final BirthdayEntry entry;
  final Color accent;
  final Color track;
  final Widget avatar;
  final List<Widget> details;
  final Option<VoidCallback> onTap;
  final bool isDashed;

  @override
  Widget build(BuildContext context) {
    final content = InkWell(
      borderRadius: AppRadius.cardBorder,
      onTap: onTap.toNullable(),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.m + 2),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CountdownRing(
                  progress: countdownProgress(entry),
                  color: accent,
                  track: track,
                  child: avatar,
                ),
                const Spacer(),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '${countdownValue(entry)}',
                      style: GoogleFonts.outfit(
                        fontSize: 34,
                        fontWeight: FontWeight.w700,
                        height: 1,
                        color: accent,
                      ),
                    ),
                    Text(
                      countdownUnit(entry),
                      style: AppTypo.body.copyWith(fontSize: 15),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.m),
            ...details,
          ],
        ),
      ),
    );
    return isDashed
        ? CustomPaint(
            painter: const DashedBorderPainter(
              color: AppColors.violet100,
              fill: Colors.transparent,
              radius: AppRadius.card,
            ),
            child: Material(type: MaterialType.transparency, child: content),
          )
        : Material(
            color: AppColors.white,
            shape: RoundedRectangleBorder(
              borderRadius: AppRadius.cardBorder,
              side: const BorderSide(color: AppColors.violet100, width: 1.5),
            ),
            child: content,
          );
  }
}
