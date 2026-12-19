import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/person/presentation/model/person_gift.dart';

class OriginLabel extends StatelessWidget {
  const OriginLabel({super.key, required this.origin, required this.isMe});

  final GiftOrigin origin;
  final bool isMe;

  @override
  Widget build(BuildContext context) {
    final (label, color) = switch (origin) {
      OriginWish() => (
        isMe ? t.person.myWish : t.person.theirWish,
        AppColors.pinkDark,
      ),
      OriginMine() => (t.person.myIdea, AppColors.violet700),
      OriginOther(:final name) => (
        t.person.ideaOf(name: name.trim().split(' ').first),
        AppColors.violet700,
      ),
    };
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.s + 2,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: GoogleFonts.inter(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }
}
