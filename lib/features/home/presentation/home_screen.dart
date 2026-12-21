import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/home/presentation/cubit/home_cubit.dart';
import 'package:memory_gifts/features/home/presentation/model/home_overview.dart';
import 'package:memory_gifts/features/home/presentation/widgets/family_activity_section.dart';
import 'package:memory_gifts/features/home/presentation/widgets/home_header.dart';
import 'package:memory_gifts/features/home/presentation/widgets/home_summary.dart';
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
                  const SizedBox(height: AppSpacing.l),
                  HomeSummary(
                    user: user,
                    overview: overview,
                    isLoading: isLoading,
                  ),
                ],
              ),
            ),
            if (overview.upcoming.isNotEmpty || overview.next.isNone()) ...[
              const SizedBox(height: AppSpacing.xl),
              UpcomingBirthdays(
                upcoming: overview.upcoming,
                user: user,
                isLoading: isLoading,
              ),
            ],
            const SizedBox(height: AppSpacing.xl),
            Padding(
              padding: AppSpacing.paddingHorizontal,
              child: FamilyActivitySection(
                activity: overview.activity,
                isLoading: isLoading,
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
