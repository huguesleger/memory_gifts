import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/util/safe_cubit.dart';
import 'package:memory_gifts/features/profile_setup/presentation/birthday_picker/cubit/birthday_picker_state.dart';

class BirthdayPickerCubit extends SafeCubit<BirthdayPickerState> {
  BirthdayPickerCubit({
    required Option<DateTime> initial,
    required DateTime today,
  }) : super(
         BirthdayPickerState(
           today: today,
           visibleMonth: initial
               .map((date) => DateTime(date.year, date.month))
               .getOrElse(
                 () => DateTime(today.year - _defaultAge, today.month),
               ),
           selected: initial,
         ),
       );

  static const int _defaultAge = 30;

  DateTime get _visible => state.visibleMonth;

  void previousMonth() => _show(DateTime(_visible.year, _visible.month - 1));

  void nextMonth() => _show(DateTime(_visible.year, _visible.month + 1));

  void selectMonth(int month) => _show(DateTime(_visible.year, month));

  void selectYear(int year) => _show(DateTime(year, _visible.month));

  void selectDay(DateTime day) => emit(state.copyWith(selected: Some(day)));

  void _show(DateTime month) => emit(
    state.copyWith(
      visibleMonth: month.isBefore(state.firstMonth)
          ? state.firstMonth
          : month.isAfter(state.lastMonth)
          ? state.lastMonth
          : month,
    ),
  );
}
