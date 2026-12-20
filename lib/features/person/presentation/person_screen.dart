import 'package:flutter/material.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/widgets/skeleton/app_skeletonizer.dart';
import 'package:memory_gifts/features/person/presentation/cubit/person_state.dart';
import 'package:memory_gifts/features/person/presentation/widgets/add_gift_bar.dart';
import 'package:memory_gifts/features/person/presentation/widgets/countdown_card.dart';
import 'package:memory_gifts/features/person/presentation/widgets/gift_filters.dart';
import 'package:memory_gifts/features/person/presentation/widgets/good_to_know_card.dart';
import 'package:memory_gifts/features/person/presentation/widgets/gift_grid.dart';
import 'package:memory_gifts/features/person/presentation/widgets/person_header.dart';
import 'package:memory_gifts/features/person/presentation/widgets/secret_note.dart';

class PersonScreen extends StatelessWidget {
  const PersonScreen({super.key, required this.state, this.isLoading = false});

  static const double _bottomButtonSpace = 112;

  final PersonLoaded state;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final overview = state.overview;
    return Scaffold(
      backgroundColor: AppColors.violet50,
      extendBody: true,
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: PersonHeader(person: overview.person)),
          SliverPadding(
            padding: AppSpacing.paddingHorizontal,
            sliver: SliverList.list(
              children: [
                AppSkeletonizer(
                  enabled: isLoading,
                  child: CountdownCard(overview: overview),
                ),
                const SizedBox(height: AppSpacing.l - 2),
                if (!overview.isMe && !overview.person.usefulInfo.isEmpty) ...[
                  GoodToKnowCard(person: overview.person),
                  const SizedBox(height: AppSpacing.l - 2),
                ],
                SecretNote(person: overview.person, isMe: overview.isMe),
                const SizedBox(height: AppSpacing.l - 2),
                if (!overview.isMe) ...[
                  AppSkeletonizer(
                    enabled: isLoading,
                    child: GiftFilters(state: state),
                  ),
                  const SizedBox(height: AppSpacing.m + 2),
                ],
              ],
            ),
          ),
          AppSkeletonizer.sliver(
            enabled: isLoading,
            child: GiftGrid(state: state),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: _bottomButtonSpace)),
        ],
      ),
      bottomNavigationBar: AddGiftBar(
        person: overview.person,
        isMe: overview.isMe,
      ),
    );
  }
}
