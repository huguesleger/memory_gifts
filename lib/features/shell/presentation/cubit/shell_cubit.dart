import 'package:memory_gifts/core/util/safe_cubit.dart';
import 'package:memory_gifts/features/shell/presentation/cubit/app_tab.dart';

class ShellCubit extends SafeCubit<AppTab> {
  ShellCubit() : super(const HomeTab());

  void select(AppTab tab) => emit(tab);
}
