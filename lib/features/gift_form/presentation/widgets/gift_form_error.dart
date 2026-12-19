import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/failures/failure.dart';
import 'package:memory_gifts/core/failures/failure_message.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_button.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';
import 'package:memory_gifts/features/gift_form/presentation/cubit/gift_form_cubit.dart';

class GiftFormError extends StatelessWidget {
  const GiftFormError({super.key, required this.failure});

  final Failure failure;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(),
    body: Center(
      child: Padding(
        padding: AppSpacing.paddingAll,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              t.giftForm.loadError,
              style: AppTypo.itemTitle,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.s),
            Text(
              failureMessage(failure),
              style: AppTypo.body,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.l),
            AppButton.tonal(
              label: t.giftForm.retry,
              onPressed: Some(context.read<GiftFormCubit>().retry),
            ),
          ],
        ),
      ),
    ),
  );
}
