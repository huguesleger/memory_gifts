import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/features/gift/domain/entities/gift.dart';
import 'package:memory_gifts/features/person/presentation/cubit/person_cubit.dart';
import 'package:memory_gifts/features/person/presentation/widgets/filter_pill.dart';

class OccasionFilter extends StatelessWidget {
  const OccasionFilter({super.key, required this.selected});

  static const List<Option<GiftOccasion>> _choices = [
    None(),
    Some(BirthdayOccasion()),
    Some(ChristmasOccasion()),
    Some(OtherOccasion()),
  ];

  final Option<GiftOccasion> selected;

  static String labelOf(Option<GiftOccasion> occasion) => occasion.match(
    () => t.person.allOccasions,
    (occasion) => switch (occasion) {
      BirthdayOccasion() => t.person.occasionBirthday,
      ChristmasOccasion() => t.person.occasionChristmas,
      OtherOccasion() => t.person.occasionOther,
    },
  );

  @override
  Widget build(BuildContext context) => Builder(
    builder: (context) => FilterPill(
      label: labelOf(selected),
      isSelected: selected.isSome(),
      trailing: Icon(
        LucideIcons.chevronDown,
        size: 20,
        color: selected.isSome() ? AppColors.white : AppColors.ink2,
      ),
      onTap: () => _open(context),
    ),
  );

  Future<void> _open(BuildContext context) {
    final cubit = context.read<PersonCubit>();
    final box = context.findRenderObject() as RenderBox;
    final origin = box.localToGlobal(Offset(0, box.size.height + 4));
    return showMenu<int>(
      context: context,
      color: AppColors.white,
      position: RelativeRect.fromLTRB(origin.dx, origin.dy, origin.dx, 0),
      items: [
        for (final (index, choice) in _choices.indexed)
          PopupMenuItem(value: index, child: Text(labelOf(choice))),
      ],
    ).then(
      (index) => Option.fromNullable(
        index,
      ).map((index) => cubit.selectOccasion(_choices[index])),
    );
  }
}
