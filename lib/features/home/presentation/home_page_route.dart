import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:memory_gifts/features/home/presentation/model/home_bones.dart';
import 'package:memory_gifts/features/home/presentation/cubit/home_cubit.dart';
import 'package:memory_gifts/features/home/presentation/cubit/home_state.dart';
import 'package:memory_gifts/features/home/presentation/home_screen.dart';
import 'package:memory_gifts/core/widgets/error/error_view.dart';
import 'package:memory_gifts/features/profile/domain/entities/app_user.dart';

class HomePageRoute extends StatelessWidget {
  const HomePageRoute({super.key, required this.user});

  final AppUser user;

  @override
  Widget build(BuildContext context) => BlocProvider(
    key: ValueKey(user.groupIds.join()),
    create: (context) => HomeCubit(
      uid: user.uid,
      groupIds: user.groupIds,
      peopleRepository: context.read(),
      giftRepository: context.read(),
      groupRepository: context.read(),
      childRepository: context.read(),
    )..start(),
    child: BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) => switch (state) {
        HomeLoading() => HomeScreen(
          user: user,
          overview: homeBones,
          isLoading: true,
        ),
        HomeLoaded(:final overview) => HomeScreen(
          user: user,
          overview: overview,
        ),
        HomeFailed(:final failure) => ErrorView(
          failure: failure,
          onRetry: context.read<HomeCubit>().retry,
        ),
      },
    ),
  );
}
