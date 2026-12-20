import 'package:memory_gifts/features/profile/domain/entities/useful_info.dart';

mixin UsefulInfoEditing {
  UsefulInfo get usefulInfo;

  void editUsefulInfo(UsefulInfo info);

  void changeTop(String value) =>
      editUsefulInfo(usefulInfo.copyWith(top: value));

  void changeBottom(String value) =>
      editUsefulInfo(usefulInfo.copyWith(bottom: value));

  void changeShoes(String value) =>
      editUsefulInfo(usefulInfo.copyWith(shoes: value));

  void toggleColor(String key) => editUsefulInfo(
    usefulInfo.copyWith(colors: _toggled(usefulInfo.colors, key)),
  );

  void addAllergy(String value) => editUsefulInfo(
    usefulInfo.copyWith(allergies: _added(usefulInfo.allergies, value)),
  );

  void removeAllergy(String value) => editUsefulInfo(
    usefulInfo.copyWith(allergies: _removed(usefulInfo.allergies, value)),
  );

  void addOwned(String value) => editUsefulInfo(
    usefulInfo.copyWith(owned: _added(usefulInfo.owned, value)),
  );

  void removeOwned(String value) => editUsefulInfo(
    usefulInfo.copyWith(owned: _removed(usefulInfo.owned, value)),
  );
}

List<String> _toggled(List<String> values, String value) =>
    values.contains(value) ? _removed(values, value) : [...values, value];

List<String> _removed(List<String> values, String value) =>
    values.where((item) => item != value).toList();

List<String> _added(List<String> values, String value) =>
    value.trim().isEmpty || values.contains(value.trim())
    ? values
    : [...values, value.trim()];
