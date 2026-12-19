import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/features/notifications/domain/entities/app_notification.dart';

typedef KindStyle = ({IconData icon, Color background, Color foreground});

KindStyle kindStyle(NotificationKind kind) => switch (kind) {
  ReservedKind() => (
    icon: LucideIcons.gift,
    background: AppColors.apricotLight,
    foreground: AppColors.apricotDark,
  ),
  ReleasedKind() => (
    icon: LucideIcons.undo2,
    background: AppColors.violet100,
    foreground: AppColors.violet600,
  ),
  UnboughtKind() => (
    icon: LucideIcons.shoppingCart,
    background: AppColors.errorLight,
    foreground: AppColors.error,
  ),
  BirthdayKind() => (
    icon: LucideIcons.cake,
    background: AppColors.pinkLight,
    foreground: AppColors.pinkDark,
  ),
  ChristmasKind() => (
    icon: LucideIcons.treePine,
    background: AppColors.mint,
    foreground: AppColors.mintDark,
  ),
  MemberJoinedKind() => (
    icon: LucideIcons.hand,
    background: AppColors.sky,
    foreground: AppColors.skyDark,
  ),
};
