import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:memory_gifts/features/family/presentation/hub/model/family_bones.dart';
import 'package:memory_gifts/features/family/presentation/hub/cubit/family_cubit.dart';
import 'package:memory_gifts/features/family/presentation/hub/cubit/family_state.dart';
import 'package:memory_gifts/features/family/presentation/hub/family_screen.dart';
import 'package:memory_gifts/core/widgets/error/error_view.dart';
import 'package:memory_gifts/features/profile/domain/entities/app_user.dart';

class FamilyPageRoute extends StatelessWidget {
  const FamilyPageRoute({super.key, required this.user});

  final AppUser user;

  @override
  Widget build(BuildContext context) => BlocProvider(
    key: ValueKey(user.groupIds.join()),
    create: (context) => FamilyCubit(
      uid: user.uid,
      groupIds: user.groupIds,
      groupRepository: context.read(),
      peopleRepository: context.read(),
      childRepository: context.read(),
    )..start(),
    child: BlocBuilder<FamilyCubit, FamilyState>(
      builder: (context, state) => switch (state) {
        FamilyLoading() => FamilyScreen(
          user: user,
          overview: familyBones,
          isLoading: true,
        ),
        FamilyLoaded(:final overview) => FamilyScreen(
          user: user,
          overview: overview,
        ),
        FamilyFailed(:final failure) => ErrorView(
          failure: failure,
          onRetry: context.read<FamilyCubit>().retry,
        ),
      },
    ),
  );
}
