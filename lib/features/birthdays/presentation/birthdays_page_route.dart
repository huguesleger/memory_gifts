import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:memory_gifts/features/birthdays/presentation/model/birthdays_bones.dart';
import 'package:memory_gifts/core/widgets/error/error_page.dart';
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
        BirthdaysLoading() => BirthdaysScreen(
          user: user,
          state: birthdaysBones,
          isLoading: true,
        ),
        final BirthdaysLoaded loaded => BirthdaysScreen(
          user: user,
          state: loaded,
        ),
        BirthdaysFailed(:final failure) => ErrorPage(
          failure: failure,
          onRetry: context.read<BirthdaysCubit>().retry,
        ),
      },
    ),
  );
}
