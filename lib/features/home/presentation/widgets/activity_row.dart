import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/widgets/avatar/person_avatar.dart';
import 'package:memory_gifts/features/home/presentation/model/family_activity.dart';
import 'package:memory_gifts/features/home/presentation/widgets/birthday_texts.dart';

class ActivityRow extends StatelessWidget {
  const ActivityRow({
    super.key,
    required this.activity,
    required this.colors,
    required this.now,
  });

  final FamilyActivity activity;
  final (Color, Color) colors;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final text = GoogleFonts.inter(fontSize: 15.5, color: AppColors.ink);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      child: Row(
        children: [
          PersonAvatar(
            initial: activity.actor.initial,
            photoUrl: activity.actor.photoUrl,
            size: 44,
            background: colors.$1,
            foreground: colors.$2,
          ),
          const SizedBox(width: AppSpacing.m),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: activity.actor.displayName,
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                      TextSpan(text: ' ${_action(activity)}'),
                    ],
                  ),
                  style: text,
                ),
                const SizedBox(height: 2),
                Text(
                  agoLabel(activity.at, now),
                  style: GoogleFonts.inter(fontSize: 14, color: AppColors.ink2),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static String _action(FamilyActivity activity) => switch (activity) {
    ReservedActivity(:final recipient) => t.home.activityReserved(
      name: recipient.displayName,
    ),
    WishesAddedActivity(:final count) =>
      count == 1
          ? t.home.activityWishesOne
          : t.home.activityWishesMany(n: count),
    IdeasAddedActivity(:final recipient, :final count) =>
      count == 1
          ? t.home.activityIdeaOne(name: recipient.displayName)
          : t.home.activityIdeasMany(n: count, name: recipient.displayName),
  };
}
