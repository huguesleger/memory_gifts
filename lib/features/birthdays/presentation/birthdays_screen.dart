import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';
import 'package:memory_gifts/core/util/navigation/app_navigator.dart';
import 'package:memory_gifts/core/widgets/navigation/back_square_button.dart';
import 'package:memory_gifts/core/widgets/skeleton/app_skeletonizer.dart';
import 'package:memory_gifts/features/birthdays/presentation/cubit/birthdays_cubit.dart';
import 'package:memory_gifts/features/birthdays/presentation/cubit/birthdays_state.dart';
import 'package:memory_gifts/features/birthdays/presentation/model/birthday_entry.dart';
import 'package:memory_gifts/features/birthdays/presentation/widgets/birthdays_content.dart';
import 'package:memory_gifts/features/birthdays/presentation/widgets/month_filters.dart';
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
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppColors.violet50,
    body: SafeArea(
      child: ListView(
        padding: const EdgeInsets.only(top: AppSpacing.s, bottom: 40),
        children: [
          Padding(
            padding: AppSpacing.paddingHorizontal,
            child: Row(
              spacing: AppSpacing.l - 4,
              children: [
                const BackSquareButton(),
                Text(t.birthdays.title, style: AppTypo.displayTitle),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.l),
          AppSkeletonizer(
            enabled: isLoading,
            child: MonthFilters(
              months: state.months,
              selected: state.filter,
              onSelect: context.read<BirthdaysCubit>().select,
            ),
          ),
          const SizedBox(height: AppSpacing.l),
          Padding(
            padding: AppSpacing.paddingHorizontal,
            child: AppSkeletonizer(
              enabled: isLoading,
              child: state.entries.whereType<PersonEntry>().isEmpty
                  ? Text(t.birthdays.empty, style: AppTypo.body)
                  : BirthdaysContent(
                      entries: state.shown,
                      allEntries: state.entries,
                      onOpen: (entry) => pushPage(
                        context,
                        PersonPageRoute(person: entry.person, user: user),
                      ),
                    ),
            ),
          ),
        ],
      ),
    ),
  );
}
