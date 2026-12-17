import 'package:fpdart/fpdart.dart';

class BirthdayPickerState {
  const BirthdayPickerState({
    required this.today,
    required this.visibleMonth,
    required this.selected,
  });

  static const int firstYear = 1900;

  final DateTime today;
  final DateTime visibleMonth;
  final Option<DateTime> selected;

  DateTime get firstMonth => DateTime(firstYear);

  DateTime get lastMonth => DateTime(today.year, today.month);

  bool get canGoPrevious => visibleMonth.isAfter(firstMonth);

  bool get canGoNext => visibleMonth.isBefore(lastMonth);

  List<int> get years =>
      List.generate(today.year - firstYear + 1, (index) => today.year - index);

  bool isSelected(DateTime day) => selected.match(
    () => false,
    (date) =>
        date.year == day.year && date.month == day.month && date.day == day.day,
  );

  bool isSelectable(DateTime day) => !day.isAfter(today);

  BirthdayPickerState copyWith({
    DateTime? visibleMonth,
    Option<DateTime>? selected,
  }) => BirthdayPickerState(
    today: today,
    visibleMonth: visibleMonth ?? this.visibleMonth,
    selected: selected ?? this.selected,
  );
}
