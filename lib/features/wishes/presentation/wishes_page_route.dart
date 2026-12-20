import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:memory_gifts/core/widgets/loader/app_loader.dart';
import 'package:memory_gifts/features/profile/domain/entities/app_user.dart';
import 'package:memory_gifts/features/wishes/presentation/cubit/wishes_cubit.dart';
import 'package:memory_gifts/features/wishes/presentation/cubit/wishes_state.dart';
import 'package:memory_gifts/core/widgets/error/error_view.dart';
import 'package:memory_gifts/features/wishes/presentation/wishes_screen.dart';

class WishesPageRoute extends StatelessWidget {
  const WishesPageRoute({super.key, required this.user});

  final AppUser user;

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (context) =>
        WishesCubit(uid: user.uid, giftRepository: context.read())..start(),
    child: BlocBuilder<WishesCubit, WishesState>(
      builder: (context, state) => switch (state) {
        WishesLoading() => const Center(child: AppLoader()),
        final WishesLoaded loaded => WishesScreen(state: loaded, uid: user.uid),
        WishesFailed(:final failure) => ErrorView(
          failure: failure,
          onRetry: context.read<WishesCubit>().retry,
        ),
      },
    ),
  );
}
