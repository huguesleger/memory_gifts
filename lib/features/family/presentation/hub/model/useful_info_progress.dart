import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/features/profile/domain/entities/useful_info.dart';

extension UsefulInfoProgress on UsefulInfo {
  List<(bool, String)> get _parts => [
    (hasSizes, t.family.usefulInfo.missingSizes),
    (colors.isNotEmpty, t.family.usefulInfo.missingColors),
    (allergies.isNotEmpty, t.family.usefulInfo.missingAllergies),
    (owned.isNotEmpty, t.family.usefulInfo.missingOwned),
  ];

  List<bool> get filledParts => _parts.map((part) => part.$1).toList();

  int get filledCount => filledParts.where((filled) => filled).length;

  Option<String> get firstMissing => Option.fromNullable(
    _parts.where((part) => !part.$1).firstOrNull,
  ).map((part) => part.$2);
}
