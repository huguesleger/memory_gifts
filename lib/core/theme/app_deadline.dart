import 'package:flutter/material.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';

sealed class AppDeadline {
  const AppDeadline();

  factory AppDeadline.of(int daysLeft) =>
      daysLeft < _urgentDays ? const UrgentDeadline() : const DistantDeadline();

  static const int _urgentDays = 30;

  Color get background => switch (this) {
    UrgentDeadline() => AppColors.apricot,
    DistantDeadline() => AppColors.violet100,
  };

  Color get foreground => switch (this) {
    UrgentDeadline() => AppColors.ink,
    DistantDeadline() => AppColors.violet700,
  };
}

final class UrgentDeadline extends AppDeadline {
  const UrgentDeadline();
}

final class DistantDeadline extends AppDeadline {
  const DistantDeadline();
}
