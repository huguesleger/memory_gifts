import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:memory_gifts/features/person/presentation/model/person_bones.dart';
import 'package:memory_gifts/core/widgets/feedback/show_failure.dart';
import 'package:memory_gifts/features/people/domain/entities/person.dart';
import 'package:memory_gifts/features/person/presentation/cubit/person_cubit.dart';
import 'package:memory_gifts/features/person/presentation/cubit/person_state.dart';
import 'package:memory_gifts/features/person/presentation/person_screen.dart';
import 'package:memory_gifts/core/widgets/error/error_page.dart';
import 'package:memory_gifts/features/profile/domain/entities/app_user.dart';

class PersonPageRoute extends StatelessWidget {
  const PersonPageRoute({super.key, required this.person, required this.user});

  final Person person;
  final AppUser user;

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (context) => PersonCubit(
      person: person,
      uid: user.uid,
      groupIds: user.groupIds,
      peopleRepository: context.read(),
      giftRepository: context.read(),
    )..start(),
    child: BlocConsumer<PersonCubit, PersonState>(
      listenWhen: (previous, current) => switch ((previous, current)) {
        (final PersonLoaded before, final PersonLoaded after) =>
          before.actionFailure != after.actionFailure,
        _ => false,
      },
      listener: (context, state) => switch (state) {
        PersonLoaded(:final actionFailure) => actionFailure.map(
          (failure) => showFailure(context, failure),
        ),
        PersonLoading() || PersonFailed() => null,
      },
      builder: (context, state) => switch (state) {
        PersonLoading() => PersonScreen(
          state: PersonLoaded(
            overview: personBones(person: person, uid: user.uid),
          ),
          isLoading: true,
        ),
        final PersonLoaded loaded => PersonScreen(state: loaded),
        PersonFailed(:final failure) => ErrorPage(
          failure: failure,
          onRetry: context.read<PersonCubit>().retry,
        ),
      },
    ),
  );
}
