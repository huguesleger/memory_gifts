import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/failures/failure.dart';
import 'package:memory_gifts/core/failures/failure_message.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_button.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';
import 'package:memory_gifts/features/home/presentation/cubit/home_cubit.dart';

class HomeError extends StatelessWidget {
  const HomeError({super.key, required this.failure});

  final Failure failure;

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: AppSpacing.paddingAll,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            failureMessage(failure),
            style: AppTypo.itemTitle,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSpacing.l),
          AppButton.tonal(
            label: t.home.retry,
            onPressed: Some(context.read<HomeCubit>().retry),
          ),
        ],
      ),
    ),
  );
}
