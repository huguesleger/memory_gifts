import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/features/app_update/domain/entities/app_release.dart';

(IconData, Color, Color) noteStyle(NoteIcon icon) => switch (icon) {
  LinkNoteIcon() => (
    LucideIcons.link,
    AppColors.violet100,
    AppColors.violet600,
  ),
  BellNoteIcon() => (
    LucideIcons.bell,
    AppColors.apricotLight,
    AppColors.apricotDark,
  ),
  BugNoteIcon() => (LucideIcons.bug, AppColors.mint, AppColors.mintDark),
  GiftNoteIcon() => (LucideIcons.gift, AppColors.pinkLight, AppColors.pinkDark),
  SparkleNoteIcon() => (LucideIcons.sparkles, AppColors.sky, AppColors.skyDark),
};
