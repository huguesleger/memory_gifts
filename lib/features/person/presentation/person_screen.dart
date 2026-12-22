import 'package:flutter/material.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/widgets/skeleton/app_skeletonizer.dart';
import 'package:memory_gifts/features/person/presentation/cubit/person_state.dart';
import 'package:memory_gifts/features/person/presentation/widgets/add_gift_bar.dart';
import 'package:memory_gifts/features/person/presentation/widgets/good_to_know_card.dart';
import 'package:memory_gifts/features/person/presentation/widgets/person_gift_sections.dart';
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
      body: ListView(
        padding: const EdgeInsets.only(bottom: _bottomButtonSpace),
        children: [
          PersonHeader(overview: overview, isLoading: isLoading),
          Padding(
            padding: AppSpacing.paddingHorizontal,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SecretNote(person: overview.person, isMe: overview.isMe),
                const SizedBox(height: AppSpacing.m + 2),
                if (!overview.isMe && !overview.person.usefulInfo.isEmpty) ...[
                  GoodToKnowCard(person: overview.person),
                  const SizedBox(height: AppSpacing.l + 4),
                ],
                AppSkeletonizer(
                  enabled: isLoading,
                  child: PersonGiftSections(state: state),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: AddGiftBar(
        person: overview.person,
        isMe: overview.isMe,
      ),
    );
  }
}
