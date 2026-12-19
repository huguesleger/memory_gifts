import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';

class AppTheme {
  static final ThemeData defaultTheme = _build();

  static OutlineInputBorder _fieldBorder(Color color) => OutlineInputBorder(
    borderRadius: AppRadius.fieldBorder,
    borderSide: BorderSide(color: color, width: 1.5),
  );

  static ThemeData _build() {
    final ThemeData base = ThemeData.light();

    return base.copyWith(
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.violet600,
        primary: AppColors.violet600,
        secondary: AppColors.apricot,
        surface: AppColors.white,
        onSurface: AppColors.ink,
      ),
      scaffoldBackgroundColor: AppColors.violet50,
      actionIconTheme: ActionIconThemeData(
        backButtonIconBuilder: (_) => const Icon(LucideIcons.chevronLeft),
        closeButtonIconBuilder: (_) => const Icon(LucideIcons.x),
      ),
      textTheme: GoogleFonts.interTextTheme(
        base.textTheme,
      ).apply(bodyColor: AppColors.ink, displayColor: AppColors.ink),
      cardTheme: CardThemeData(
        color: AppColors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: AppRadius.cardBorder),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.white,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 17,
        ),
        hintStyle: GoogleFonts.inter(
          fontSize: 16,
          color: AppColors.ink2.withValues(alpha: 0.75),
        ),
        errorStyle: GoogleFonts.inter(fontSize: 13, color: AppColors.error),
        errorMaxLines: 2,
        prefixIconColor: AppColors.ink2,
        suffixIconColor: AppColors.ink2,
        border: _fieldBorder(AppColors.violet100),
        enabledBorder: _fieldBorder(AppColors.violet100),
        focusedBorder: _fieldBorder(AppColors.violet600),
        errorBorder: _fieldBorder(AppColors.error),
        focusedErrorBorder: _fieldBorder(AppColors.error),
      ),
    );
  }
}
