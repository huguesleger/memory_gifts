import 'package:flutter/material.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/widgets/skeleton/app_skeletonizer.dart';
import 'package:memory_gifts/features/home/presentation/model/home_overview.dart';
import 'package:memory_gifts/features/home/presentation/widgets/home_highlights.dart';
import 'package:memory_gifts/features/home/presentation/widgets/home_stats.dart';
import 'package:memory_gifts/features/home/presentation/widgets/next_birthday_card.dart';
import 'package:memory_gifts/features/home/presentation/widgets/quick_note_field.dart';
import 'package:memory_gifts/features/profile/domain/entities/app_user.dart';

class HomeSummary extends StatelessWidget {
  const HomeSummary({
    super.key,
    required this.user,
    required this.overview,
    required this.isLoading,
  });

  final AppUser user;
  final HomeOverview overview;
  final bool isLoading;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      const QuickNoteField(),
      ...overview.next.match(
        () => const <Widget>[],
        (next) => [
          const SizedBox(height: AppSpacing.m),
          AppSkeletonizer(
            enabled: isLoading,
            child: NextBirthdayCard(birthday: next, user: user),
          ),
        ],
      ),
      AppSkeletonizer(
        enabled: isLoading,
        child: HomeHighlights(overview: overview),
      ),
      const SizedBox(height: AppSpacing.m),
      AppSkeletonizer(
        enabled: isLoading,
        child: HomeStats(
          uid: user.uid,
          reservationCount: overview.reservationCount,
          toBuyCount: overview.toBuyCount,
          wishCount: overview.wishCount,
        ),
      ),
    ],
  );
}
