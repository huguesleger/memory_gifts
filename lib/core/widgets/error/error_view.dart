import 'package:flutter/material.dart';
import 'package:memory_gifts/core/failures/failure.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';
import 'package:memory_gifts/core/widgets/error/error_actions.dart';
import 'package:memory_gifts/core/widgets/error/error_content.dart';

class ErrorView extends StatelessWidget {
  ErrorView({super.key, required Failure failure, required this.onRetry})
    : content = failure.errorContent;

  final ErrorContent content;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) => ColoredBox(
    color: AppColors.violet50,
    child: SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, AppSpacing.l, 24, AppSpacing.l),
        child: Column(
          children: [
            Expanded(
              child: Center(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Image.asset(
                        'assets/illustrations/error.png',
                        height: 260,
                        fit: BoxFit.contain,
                      ),
                      const SizedBox(height: AppSpacing.xl),
                      Text(
                        content.title,
                        style: AppTypo.displayTitle.copyWith(fontSize: 28),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: AppSpacing.m),
                      Text(
                        content.message,
                        style: AppTypo.body.copyWith(fontSize: 15, height: 1.5),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.l),
            ErrorActions(action: content.action, onRetry: onRetry),
          ],
        ),
      ),
    ),
  );
}
