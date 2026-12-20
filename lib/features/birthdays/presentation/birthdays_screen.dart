import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/widgets/skeleton/app_skeletonizer.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';
import 'package:memory_gifts/core/util/navigation/app_navigator.dart';
import 'package:memory_gifts/core/widgets/navigation/back_square_button.dart';
import 'package:memory_gifts/features/birthdays/presentation/cubit/birthdays_cubit.dart';
import 'package:memory_gifts/features/birthdays/presentation/cubit/birthdays_state.dart';
import 'package:memory_gifts/features/birthdays/presentation/model/birthday_entry.dart';
import 'package:memory_gifts/features/birthdays/presentation/widgets/group_filters.dart';
import 'package:memory_gifts/features/birthdays/presentation/widgets/month_section_view.dart';
import 'package:memory_gifts/features/family/presentation/widgets/screen_title.dart';
import 'package:memory_gifts/features/person/presentation/person_page_route.dart';
import 'package:memory_gifts/features/profile/domain/entities/app_user.dart';

class BirthdaysScreen extends StatelessWidget {
  const BirthdaysScreen({
    super.key,
    required this.user,
    required this.state,
    this.isLoading = false,
  });

  final AppUser user;
  final BirthdaysLoaded state;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final people = state.sections
        .expand((section) => section.entries)
        .whereType<PersonEntry>()
        .map((entry) => entry.person.id)
        .toList();
    return Scaffold(
      backgroundColor: AppColors.violet50,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.only(top: AppSpacing.s, bottom: 40),
          children: [
            Padding(
              padding: AppSpacing.paddingHorizontal,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const BackSquareButton(),
                  const SizedBox(height: AppSpacing.l),
                  ScreenTitle(
                    title: t.birthdays.title,
                    subtitle: Some(t.birthdays.subtitle),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.l),
            AppSkeletonizer(
              enabled: isLoading,
              child: GroupFilters(
                groups: state.groups,
                selected: state.filter,
                peopleCount: state.peopleCount,
                onSelect: context.read<BirthdaysCubit>().select,
              ),
            ),
            const SizedBox(height: AppSpacing.l),
            for (final section in state.sections)
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, AppSpacing.l),
                child: AppSkeletonizer(
                  enabled: isLoading,
                  child: MonthSectionView(
                    section: section,
                    colorsOf: (entry) =>
                        paletteAt(people.indexOf(entry.person.id)),
                    onOpen: (entry) => pushPage(
                      context,
                      PersonPageRoute(person: entry.person, user: user),
                    ),
                  ),
                ),
              ),
            if (!state.sections.any(
              (s) => s.entries.any((e) => e is PersonEntry),
            ))
              Padding(
                padding: AppSpacing.paddingHorizontal,
                child: Text(t.birthdays.empty, style: AppTypo.body),
              ),
          ],
        ),
      ),
    );
  }
}
