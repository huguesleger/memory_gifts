import 'dart:async';

import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/util/safe_cubit.dart';
import 'package:memory_gifts/core/util/skeleton_loading.dart';
import 'package:memory_gifts/features/notification_center/presentation/cubit/inbox_state.dart';
import 'package:memory_gifts/features/notifications/domain/repository/inbox_repository.dart';

class InboxCubit extends SafeCubit<InboxState> with SkeletonLoading {
  @override
  bool isSkeleton(InboxState state) => state is InboxLoading;

  InboxCubit({required String uid, required InboxRepository inboxRepository})
    : _uid = uid,
      _inboxRepository = inboxRepository,
      super(const InboxLoading());

  final String _uid;
  final InboxRepository _inboxRepository;
  Option<StreamSubscription<void>> _subscription = const None();

  void start() {
    holdSkeleton();
    _subscription = Some(
      _inboxRepository
          .watchInbox(_uid)
          .listen(
            (result) => emit(result.match(InboxFailed.new, InboxLoaded.new)),
          ),
    );
  }

  Future<Unit> retry() async {
    await _cancel();
    emit(const InboxLoading());
    start();
    return unit;
  }

  Future<Unit> markRead(String id) => _mark([id]);

  Future<Unit> markAllRead() => switch (state) {
    InboxLoaded(:final notifications) => _mark(
      notifications.where((n) => !n.read).map((n) => n.id).toList(),
    ),
    InboxLoading() || InboxFailed() => Future.value(unit),
  };

  Future<Unit> _mark(List<String> ids) => ids.isEmpty
      ? Future.value(unit)
      : _inboxRepository
            .markRead(_uid, ids)
            .match((_) => unit, (_) => unit)
            .run();

  Future<void> _cancel() =>
      _subscription.match(() => Future.value(), (s) => s.cancel());

  @override
  Future<void> close() async {
    await _cancel();
    return super.close();
  }
}
