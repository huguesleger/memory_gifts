import 'package:flutter/material.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/home/presentation/model/home_overview.dart';
import 'package:memory_gifts/features/home/presentation/widgets/christmas_card.dart';
import 'package:memory_gifts/features/home/presentation/widgets/no_idea_card.dart';

class HomeHighlights extends StatelessWidget {
  const HomeHighlights({super.key, required this.overview});

  final HomeOverview overview;

  @override
  Widget build(BuildContext context) {
    final cards = [
      ...overview.christmas.match(
        () => const <Widget>[],
        (p) => [ChristmasCard(progress: p)],
      ),
      ...overview.withoutIdea.match(
        () => const <Widget>[],
        (b) => [NoIdeaCard(birthday: b)],
      ),
    ];
    return cards.isEmpty
        ? const SizedBox.shrink()
        : Padding(
            padding: const EdgeInsets.only(top: AppSpacing.m),
            child: IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: AppSpacing.m - 4,
                children: [for (final card in cards) Expanded(child: card)],
              ),
            ),
          );
  }
}
