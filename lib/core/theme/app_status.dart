import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';

sealed class AppStatus {
  const AppStatus();

  Color get background => switch (this) {
    StatusAvailable() || StatusBought() => AppColors.mint,
    StatusReservedByMe() => AppColors.violet100,
    StatusReserved() => AppColors.apricotLight,
    StatusNoIdea() => AppColors.pinkLight,
  };

  Color get foreground => switch (this) {
    StatusAvailable() || StatusBought() => AppColors.mintDark,
    StatusReservedByMe() => AppColors.violet700,
    StatusReserved() => AppColors.apricotDark,
    StatusNoIdea() => AppColors.pinkDark,
  };

  Option<IconData> get icon => switch (this) {
    StatusBought() => const Some(LucideIcons.check),
    StatusAvailable() ||
    StatusReservedByMe() ||
    StatusReserved() ||
    StatusNoIdea() => const None(),
  };
}

final class StatusAvailable extends AppStatus {
  const StatusAvailable();
}

final class StatusReservedByMe extends AppStatus {
  const StatusReservedByMe();
}

final class StatusReserved extends AppStatus {
  const StatusReserved();
}

final class StatusBought extends AppStatus {
  const StatusBought();
}

final class StatusNoIdea extends AppStatus {
  const StatusNoIdea();
}
