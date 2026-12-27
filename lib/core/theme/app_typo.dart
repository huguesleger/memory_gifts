import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';

class AppTypo {
  static TextStyle get displayTitle => GoogleFonts.outfit(
    fontSize: 30,
    fontWeight: FontWeight.w600,
    color: AppColors.ink,
    height: 1.1,
  );

  static TextStyle get sectionTitle => GoogleFonts.outfit(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: AppColors.ink,
  );

  static TextStyle get itemTitle => GoogleFonts.inter(
    fontSize: 15,
    fontWeight: FontWeight.w600,
    color: AppColors.ink,
  );

  static TextStyle get body => GoogleFonts.inter(
    fontSize: 13,
    fontWeight: FontWeight.w400,
    color: AppColors.ink2,
  );

  static TextStyle get fieldLabel => GoogleFonts.inter(
    fontSize: 13,
    fontWeight: FontWeight.w600,
    color: AppColors.ink,
  );

  static TextStyle get caption => GoogleFonts.inter(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color: AppColors.ink2,
  );

  static TextStyle get number => GoogleFonts.outfit(
    fontSize: 30,
    fontWeight: FontWeight.w600,
    color: AppColors.ink,
  );

  static TextStyle get button =>
      GoogleFonts.inter(fontSize: 17, fontWeight: FontWeight.w600);

  static TextStyle get buttonCompact => button.copyWith(fontSize: 15);
}
