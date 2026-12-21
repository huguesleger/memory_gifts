import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/widgets/avatar/person_avatar.dart';
import 'package:memory_gifts/features/family/presentation/hub/widgets/list_row.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/check_list_card.dart';
import 'package:memory_gifts/features/people/domain/entities/person.dart';

class NextAdminChoices extends StatelessWidget {
  const NextAdminChoices({
    super.key,
    required this.candidates,
    required this.selected,
    required this.onSelect,
  });

  final List<Person> candidates;
  final Option<Person> selected;
  final ValueChanged<Person> onSelect;

  @override
  Widget build(BuildContext context) => CheckListCard(
    rows: [
      for (final (index, person) in candidates.indexed)
        ListRow(
          leading: PersonAvatar(
            initial: person.initial,
            photoUrl: person.photoUrl,
            size: 44,
            background: PersonAvatar.palette[(index + 1) % 4].$1,
            foreground: PersonAvatar.palette[(index + 1) % 4].$2,
          ),
          title: person.displayName,
          hasChevron: false,
          trailingIcon: Some(
            selected.match(() => false, (s) => s.id == person.id)
                ? const Icon(
                    LucideIcons.circleCheck,
                    color: AppColors.violet600,
                  )
                : const Icon(LucideIcons.circle, color: AppColors.violet300),
          ),
          onTap: () => onSelect(person),
        ),
    ],
  );
}
