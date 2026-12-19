import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';

sealed class AppButtonVariant {
  const AppButtonVariant();

  ButtonStyle get style => FilledButton.styleFrom(
    minimumSize: const Size.fromHeight(54),
    padding: const EdgeInsets.symmetric(horizontal: AppSpacing.m),
    elevation: 0,
    backgroundColor: background,
    foregroundColor: foreground,
    disabledBackgroundColor: disabledBackground,
    disabledForegroundColor: disabledForeground,
    textStyle: AppTypo.button.copyWith(fontSize: 17),
    shape: RoundedRectangleBorder(borderRadius: AppRadius.fieldBorder),
    side: border
        .map((color) => BorderSide(color: color, width: 1.5))
        .toNullable(),
  );

  Color get background => switch (this) {
    AppButtonPrimary() => AppColors.violet600,
    AppButtonTonal() => AppColors.violet100,
    AppButtonOutline() ||
    AppButtonOutlineAccent() ||
    AppButtonLight() => AppColors.white,
    AppButtonOutlineLight() => Colors.transparent,
    AppButtonGhostLight() => AppColors.white.withValues(alpha: 0.14),
  };

  Color get foreground => switch (this) {
    AppButtonPrimary() ||
    AppButtonOutlineLight() ||
    AppButtonGhostLight() => AppColors.white,
    AppButtonTonal() || AppButtonLight() => AppColors.violet700,
    AppButtonOutline() => AppColors.ink,
    AppButtonOutlineAccent() => AppColors.violet600,
  };

  Option<Color> get border => switch (this) {
    AppButtonOutline() ||
    AppButtonOutlineAccent() => const Some(AppColors.violet100),
    AppButtonOutlineLight() => const Some(AppColors.white),
    AppButtonPrimary() ||
    AppButtonTonal() ||
    AppButtonLight() ||
    AppButtonGhostLight() => const None(),
  };

  Color get disabledBackground => switch (this) {
    AppButtonPrimary() => AppColors.violet600.withValues(alpha: 0.45),
    AppButtonTonal() ||
    AppButtonOutline() ||
    AppButtonOutlineAccent() ||
    AppButtonLight() ||
    AppButtonOutlineLight() ||
    AppButtonGhostLight() => background.withValues(alpha: 0.6),
  };

  Color get disabledForeground => switch (this) {
    AppButtonPrimary() => AppColors.white,
    AppButtonTonal() ||
    AppButtonOutline() ||
    AppButtonOutlineAccent() ||
    AppButtonLight() ||
    AppButtonOutlineLight() ||
    AppButtonGhostLight() => foreground.withValues(alpha: 0.5),
  };
}

class AppButtonPrimary extends AppButtonVariant {
  const AppButtonPrimary();
}

class AppButtonTonal extends AppButtonVariant {
  const AppButtonTonal();
}

class AppButtonOutline extends AppButtonVariant {
  const AppButtonOutline();
}

class AppButtonOutlineAccent extends AppButtonVariant {
  const AppButtonOutlineAccent();
}

class AppButtonLight extends AppButtonVariant {
  const AppButtonLight();
}

class AppButtonOutlineLight extends AppButtonVariant {
  const AppButtonOutlineLight();
}

class AppButtonGhostLight extends AppButtonVariant {
  const AppButtonGhostLight();
}
