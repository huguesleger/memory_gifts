import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/features/my_profile/presentation/model/info_kind.dart';
import 'package:memory_gifts/features/profile/domain/entities/useful_info.dart';
import 'package:memory_gifts/features/useful_info/presentation/color_catalog.dart';

String birthdayLine(DateTime date) => t.myProfile.birthdayLine(
  date:
      '${date.day == 1 ? '1er' : '${date.day}'} '
      '${t.profileSetup.months[date.month - 1].toLowerCase()}',
);

String infoSummary(InfoKind kind, UsefulInfo info) => switch (kind) {
  SizesInfo() => _capitalized(
    [
      if (info.top.trim().isNotEmpty) t.myProfile.topValue(value: info.top),
      if (info.bottom.trim().isNotEmpty)
        t.myProfile.bottomValue(value: info.bottom),
      if (info.shoes.trim().isNotEmpty)
        t.myProfile.shoesValue(value: info.shoes),
    ].join(', '),
  ),
  ColorsInfo() => _capitalized(
    info.colors.map(colorName).join(', ').toLowerCase(),
  ),
  AllergiesInfo() => info.allergies.join(', '),
  OwnedInfo() => info.owned.join(', '),
};

int filledCount(UsefulInfo info) =>
    InfoKind.all.where((kind) => infoSummary(kind, info).isNotEmpty).length;

String _capitalized(String text) =>
    text.isEmpty ? text : text[0].toUpperCase() + text.substring(1);
