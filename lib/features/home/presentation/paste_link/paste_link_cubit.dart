import 'package:flutter/services.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/util/safe_cubit.dart';
import 'package:memory_gifts/features/home/presentation/paste_link/paste_link_state.dart';
import 'package:memory_gifts/features/link_preview/domain/entities/shared_link.dart';

class PasteLinkCubit extends SafeCubit<PasteLinkState> {
  PasteLinkCubit() : super(const PasteLinkState());

  Future<Unit> readClipboard() => Clipboard.getData(Clipboard.kTextPlain)
      .then((data) => Option.fromNullable(data?.text).flatMap(extractLink))
      .catchError((Object _) => const Option<String>.none())
      .then((copied) {
        emit(PasteLinkState(copied: copied, typed: state.typed));
        return unit;
      });

  void type(String value) =>
      emit(PasteLinkState(copied: state.copied, typed: value));
}
