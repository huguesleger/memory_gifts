import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/failures/failure.dart';
import 'package:memory_gifts/core/failures/failure_message.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_button.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';
import 'package:memory_gifts/features/notification_center/presentation/cubit/inbox_cubit.dart';

class InboxError extends StatelessWidget {
  const InboxError({super.key, required this.failure});

  final Failure failure;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: AppSpacing.xl * 2),
    child: Column(
      children: [
        Text(
          failureMessage(failure),
          style: AppTypo.itemTitle,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: AppSpacing.l),
        AppButton.tonal(
          label: t.notificationCenter.retry,
          onPressed: Some(context.read<InboxCubit>().retry),
        ),
      ],
    ),
  );
}
