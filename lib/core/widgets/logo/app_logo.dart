import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';

class AppLogo extends StatelessWidget {
  const AppLogo({super.key, this.color = AppColors.violet600, this.size = 22});

  final Color color;
  final double size;

  TextStyle _style(FontWeight weight) => GoogleFonts.outfit(
        fontSize: size,
        fontWeight: weight,
        color: color,
        letterSpacing: size * 0.08,
      );

  @override
  Widget build(BuildContext context) => Text.rich(
        TextSpan(
          children: [
            TextSpan(text: 'MEMORY', style: _style(FontWeight.w700)),
            TextSpan(text: 'GIFTS', style: _style(FontWeight.w300)),
          ],
        ),
      );
}
