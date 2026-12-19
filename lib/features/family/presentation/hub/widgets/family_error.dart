import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_button.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';
import 'package:memory_gifts/features/family/presentation/hub/cubit/family_cubit.dart';

class FamilyError extends StatelessWidget {
  const FamilyError({super.key});

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: AppSpacing.paddingAll,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            t.family.loadError,
            style: AppTypo.itemTitle,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSpacing.l),
          AppButton.tonal(
            label: t.family.retry,
            onPressed: Some(context.read<FamilyCubit>().retry),
          ),
        ],
      ),
    ),
  );
}
