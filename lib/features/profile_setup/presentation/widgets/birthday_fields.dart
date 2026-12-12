import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';
import 'package:memory_gifts/features/profile_setup/presentation/cubit/profile_setup_cubit.dart';
import 'package:memory_gifts/features/profile_setup/presentation/cubit/profile_setup_state.dart';

class BirthdayFields extends StatelessWidget {
  const BirthdayFields({super.key, required this.state});

  final ProfileSetupState state;

  static const EdgeInsets _padding = EdgeInsets.symmetric(
    horizontal: 14,
    vertical: 18,
  );

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ProfileSetupCubit>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(t.profileSetup.birthday, style: AppTypo.itemTitle),
        const SizedBox(height: AppSpacing.xs),
        Text(t.profileSetup.birthdayHint, style: AppTypo.body),
        const SizedBox(height: AppSpacing.m),
        Row(
          children: [
            Expanded(
              flex: 3,
              child: DropdownButtonFormField<int>(
                isExpanded: true,
                initialValue: state.day.toNullable(),
                decoration: InputDecoration(
                  labelText: t.profileSetup.day,
                  contentPadding: _padding,
                ),
                items: List.generate(31, (index) => index + 1)
                    .map(
                      (day) =>
                          DropdownMenuItem(value: day, child: Text('$day')),
                    )
                    .toList(),
                onChanged: (day) => cubit.updateDay(Option.fromNullable(day)),
              ),
            ),
            const SizedBox(width: AppSpacing.s),
            Expanded(
              flex: 4,
              child: DropdownButtonFormField<int>(
                isExpanded: true,
                initialValue: state.month.toNullable(),
                decoration: InputDecoration(
                  labelText: t.profileSetup.month,
                  contentPadding: _padding,
                ),
                items: t.profileSetup.months
                    .mapWithIndex(
                      (name, index) =>
                          DropdownMenuItem(value: index + 1, child: Text(name)),
                    )
                    .toList(),
                onChanged: (month) =>
                    cubit.updateMonth(Option.fromNullable(month)),
              ),
            ),
            const SizedBox(width: AppSpacing.s),
            Expanded(
              flex: 3,
              child: TextFormField(
                keyboardType: TextInputType.number,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(4),
                ],
                decoration: InputDecoration(
                  labelText: t.profileSetup.year,
                  contentPadding: _padding,
                ),
                onChanged: cubit.updateYear,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
