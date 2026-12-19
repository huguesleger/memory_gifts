import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/gift_form/presentation/cubit/gift_form_cubit.dart';
import 'package:memory_gifts/features/gift_form/presentation/model/visibility_mode.dart';

class VisibilitySwitch extends StatelessWidget {
  const VisibilitySwitch({super.key, required this.mode});

  final VisibilityMode mode;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<GiftFormCubit>();
    Widget tab(VisibilityMode target, IconData icon, String label) {
      final isSelected = target.runtimeType == mode.runtimeType;
      return Expanded(
        child: Semantics(
          button: true,
          selected: isSelected,
          child: GestureDetector(
            onTap: () => cubit.selectMode(target),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              height: 48,
              decoration: BoxDecoration(
                color: isSelected ? AppColors.white : Colors.transparent,
                borderRadius: AppRadius.chipBorder,
                boxShadow: isSelected
                    ? [
                        BoxShadow(
                          color: AppColors.violet600.withValues(alpha: 0.1),
                          blurRadius: 10,
                          offset: const Offset(0, 3),
                        ),
                      ]
                    : const [],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    icon,
                    size: 20,
                    color: isSelected ? AppColors.violet600 : AppColors.ink2,
                  ),
                  const SizedBox(width: AppSpacing.s),
                  Text(
                    label,
                    style: GoogleFonts.inter(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: isSelected ? AppColors.ink : AppColors.ink2,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(AppSpacing.xs),
      decoration: BoxDecoration(
        color: AppColors.violet100,
        borderRadius: AppRadius.fieldBorder,
      ),
      child: Row(
        children: [
          tab(const GroupsMode(), LucideIcons.users, t.giftForm.groups),
          tab(const PrivateMode(), LucideIcons.lock, t.giftForm.private),
        ],
      ),
    );
  }
}
