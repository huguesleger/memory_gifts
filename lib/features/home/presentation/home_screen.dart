import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/widgets/skeleton/app_skeletonizer.dart';
import 'package:memory_gifts/features/home/presentation/cubit/home_cubit.dart';
import 'package:memory_gifts/features/home/presentation/model/home_overview.dart';
import 'package:memory_gifts/features/home/presentation/widgets/home_header.dart';
import 'package:memory_gifts/features/home/presentation/widgets/home_stats.dart';
import 'package:memory_gifts/features/home/presentation/widgets/next_birthday_card.dart';
import 'package:memory_gifts/features/home/presentation/widgets/quick_note_field.dart';
import 'package:memory_gifts/features/home/presentation/widgets/upcoming_birthdays.dart';
import 'package:memory_gifts/features/profile/domain/entities/app_user.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.user,
    required this.overview,
    this.isLoading = false,
  });

  static const double _bottomBarSpace = 120;

  final AppUser user;
  final HomeOverview overview;
  final bool isLoading;

  @override
  Widget build(BuildContext context) => ColoredBox(
    color: AppColors.violet50,
    child: SafeArea(
      bottom: false,
      child: RefreshIndicator(
        onRefresh: context.read<HomeCubit>().refreshPeople,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(
            0,
            AppSpacing.m,
            0,
            _bottomBarSpace,
          ),
          children: [
            Padding(
              padding: AppSpacing.paddingHorizontal,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  HomeHeader(user: user),
                  ...overview.next.match(
                    () => const <Widget>[],
                    (next) => [
                      const SizedBox(height: AppSpacing.l),
                      AppSkeletonizer(
                        enabled: isLoading,
                        child: NextBirthdayCard(birthday: next, user: user),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.m),
                  const QuickNoteField(),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.xl),
            UpcomingBirthdays(
              upcoming: overview.upcoming,
              user: user,
              isLoading: isLoading,
            ),
            const SizedBox(height: AppSpacing.l),
            Padding(
              padding: AppSpacing.paddingHorizontal,
              child: AppSkeletonizer(
                enabled: isLoading,
                child: HomeStats(
                  reservationCount: overview.reservationCount,
                  wishCount: overview.wishCount,
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
