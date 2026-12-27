import 'package:flutter/material.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';
import 'package:memory_gifts/core/widgets/navigation/back_square_button.dart';

class GroupDetailMessage extends StatelessWidget {
  const GroupDetailMessage({super.key, required this.message});

  final String message;

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppColors.violet50,
    body: SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.page,
          AppSpacing.s,
          AppSpacing.page,
          AppSpacing.xl,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const BackSquareButton(),
            Expanded(
              child: Center(
                child: Text(
                  message,
                  textAlign: TextAlign.center,
                  style: AppTypo.itemTitle,
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
