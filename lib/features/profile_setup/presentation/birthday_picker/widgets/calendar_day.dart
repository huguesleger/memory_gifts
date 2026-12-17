import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';

class CalendarDay extends StatelessWidget {
  const CalendarDay({
    super.key,
    required this.day,
    required this.isSelected,
    required this.isSelectable,
    required this.onSelected,
  });

  final DateTime day;
  final bool isSelected;
  final bool isSelectable;
  final ValueChanged<DateTime> onSelected;

  @override
  Widget build(BuildContext context) => Center(
    child: InkWell(
      customBorder: const CircleBorder(),
      onTap: isSelectable ? () => onSelected(day) : null,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        width: 40,
        height: 40,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: isSelected ? AppColors.violet600 : Colors.transparent,
        ),
        child: Text(
          '${day.day}',
          style: GoogleFonts.inter(
            fontSize: 16,
            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
            color: isSelected
                ? AppColors.white
                : isSelectable
                ? AppColors.ink
                : AppColors.ink2.withValues(alpha: 0.35),
          ),
        ),
      ),
    ),
  );
}
