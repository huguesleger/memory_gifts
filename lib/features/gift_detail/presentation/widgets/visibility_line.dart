import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/gift_detail/presentation/model/detail_texts.dart';
import 'package:memory_gifts/features/gift_detail/presentation/model/gift_detail_view.dart';

class VisibilityLine extends StatelessWidget {
  const VisibilityLine({super.key, required this.view});

  final GiftDetailView view;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 2),
          child: Icon(
            view.gift.isWish ? LucideIcons.eye : LucideIcons.lock,
            size: 18,
            color: AppColors.violet600,
          ),
        ),
        const SizedBox(width: AppSpacing.m - 4),
        Expanded(
          child: Text(
            visibilityLabel(view),
            style: GoogleFonts.inter(
              fontSize: 15,
              height: 1.35,
              color: AppColors.ink2,
            ),
          ),
        ),
      ],
    ),
  );
}
