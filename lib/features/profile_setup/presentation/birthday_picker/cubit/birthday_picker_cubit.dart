import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/util/safe_cubit.dart';
import 'package:memory_gifts/features/profile_setup/presentation/birthday_picker/cubit/birthday_picker_state.dart';

class BirthdayPickerCubit extends SafeCubit<BirthdayPickerState> {
  BirthdayPickerCubit({
    required Option<DateTime> initial,
    required DateTime today,
    int defaultAge = 30,
  }) : super(
         BirthdayPickerState(
           today: today,
           visibleMonth: initial
               .map((date) => DateTime(date.year, date.month))
               .getOrElse(() => DateTime(today.year - defaultAge, today.month)),
           selected: initial,
         ),
       );

  DateTime get _visible => state.visibleMonth;

  void previousMonth() => _show(DateTime(_visible.year, _visible.month - 1));

  void nextMonth() => _show(DateTime(_visible.year, _visible.month + 1));

  void selectMonth(int month) => _show(DateTime(_visible.year, month));

  void selectYear(int year) => _show(DateTime(year, _visible.month));

  void selectDay(DateTime day) => emit(state.copyWith(selected: Some(day)));

  void _show(DateTime month) {
    final visible = month.isBefore(state.firstMonth)
        ? state.firstMonth
        : month.isAfter(state.lastMonth)
        ? state.lastMonth
        : month;
    emit(
      state.copyWith(
        visibleMonth: visible,
        selected: state.selected.map((day) => _moveTo(day, visible)),
      ),
    );
  }

  DateTime _moveTo(DateTime day, DateTime month) {
    final lastDay = DateTime(month.year, month.month + 1, 0).day;
    final moved = DateTime(month.year, month.month, day.day.clamp(1, lastDay));
    return moved.isAfter(state.today) ? state.today : moved;
  }
}
