import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/failures/failure_message.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_button.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';
import 'package:memory_gifts/features/birthdays/presentation/birthdays_screen.dart';
import 'package:memory_gifts/features/birthdays/presentation/cubit/birthdays_cubit.dart';
import 'package:memory_gifts/features/birthdays/presentation/cubit/birthdays_state.dart';
import 'package:memory_gifts/features/profile/domain/entities/app_user.dart';

class BirthdaysPageRoute extends StatelessWidget {
  const BirthdaysPageRoute({super.key, required this.user});

  final AppUser user;

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (context) => BirthdaysCubit(
      uid: user.uid,
      groupIds: user.groupIds,
      peopleRepository: context.read(),
      giftRepository: context.read(),
    )..start(),
    child: BlocBuilder<BirthdaysCubit, BirthdaysState>(
      builder: (context, state) => switch (state) {
        BirthdaysLoading() => const Scaffold(
          body: Center(child: CircularProgressIndicator()),
        ),
        final BirthdaysLoaded loaded => BirthdaysScreen(
          user: user,
          state: loaded,
        ),
        BirthdaysFailed(:final failure) => Scaffold(
          appBar: AppBar(),
          body: Center(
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
                    label: t.birthdays.retry,
                    onPressed: Some(context.read<BirthdaysCubit>().retry),
                  ),
                ],
              ),
            ),
          ),
        ),
      },
    ),
  );
}
