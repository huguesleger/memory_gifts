import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';

class AuthTextStyles {
  static TextStyle get title => GoogleFonts.outfit(
    fontSize: 30,
    fontWeight: FontWeight.w700,
    color: AppColors.ink,
    height: 1.15,
  );

  static TextStyle get subtitle =>
      GoogleFonts.inter(fontSize: 15, color: AppColors.ink2, height: 1.4);
}
