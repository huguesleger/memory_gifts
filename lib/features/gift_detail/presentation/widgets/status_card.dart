import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/gift_detail/presentation/model/detail_texts.dart';
import 'package:memory_gifts/features/gift_detail/presentation/model/gift_detail_view.dart';
import 'package:memory_gifts/features/gift_detail/presentation/widgets/status_actions.dart';
import 'package:memory_gifts/features/gift_detail/presentation/widgets/status_stepper.dart';

class StatusCard extends StatelessWidget {
  const StatusCard({
    super.key,
    required this.view,
    required this.isPending,
    required this.isLocked,
  });

  final GiftDetailView view;
  final bool isPending;
  final bool isLocked;

  @override
  Widget build(BuildContext context) {
    final actions = statusActions(
      context,
      status: view.status,
      isPending: isPending,
      isLocked: isLocked,
    );
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: AppRadius.cardBorder,
        border: Border.all(color: AppColors.violet100, width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          StatusStepper(current: stepIndex(view.status)),
          ...statusMessage(view).match(
            () => const <Widget>[],
            (message) => [
              const SizedBox(height: AppSpacing.m),
              const Divider(height: 1, color: AppColors.violet100),
              const SizedBox(height: AppSpacing.m),
              Row(
                spacing: AppSpacing.m - 4,
                children: [
                  Icon(
                    message.$2 ? LucideIcons.check : LucideIcons.lock,
                    size: 18,
                    color: message.$2 ? AppColors.mintDark : AppColors.ink2,
                  ),
                  Expanded(
                    child: Text(
                      message.$1,
                      style: GoogleFonts.inter(
                        fontSize: 15,
                        height: 1.35,
                        color: AppColors.ink2,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          for (final (index, action) in actions.indexed) ...[
            SizedBox(height: index == 0 ? AppSpacing.m : AppSpacing.xs),
            action,
          ],
        ],
      ),
    );
  }
}
