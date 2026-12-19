import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/features/profile_setup/presentation/birthday_picker/cubit/birthday_picker_cubit.dart';

void main() {
  final today = DateTime(2026, 12, 19);

  BirthdayPickerCubit pickerOn(DateTime selected) =>
      BirthdayPickerCubit(initial: Some(selected), today: today);

  test('changer d’année déplace le jour choisi', () {
    final cubit = pickerOn(DateTime(1996, 12, 14))..selectYear(1992);
    expect(cubit.state.selected, Some(DateTime(1992, 12, 14)));
  });

  test('changer de mois garde un jour valide', () {
    final cubit = pickerOn(DateTime(2024, 1, 31))..selectMonth(2);
    expect(cubit.state.selected, Some(DateTime(2024, 2, 29)));
  });

  test('le jour choisi ne dépasse jamais aujourd’hui', () {
    final cubit = pickerOn(DateTime(2025, 12, 25))..selectYear(2026);
    expect(cubit.state.selected, Some(today));
  });

  test('sans jour choisi, naviguer ne choisit rien', () {
    final cubit = BirthdayPickerCubit(initial: const None(), today: today)
      ..selectYear(2020);
    expect(cubit.state.selected, const None());
  });
}
