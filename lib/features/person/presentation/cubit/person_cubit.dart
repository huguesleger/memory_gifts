import 'dart:async';

import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/failures/failure.dart';
import 'package:memory_gifts/core/util/safe_cubit.dart';
import 'package:memory_gifts/core/util/skeleton_loading.dart';
import 'package:memory_gifts/features/gift/domain/entities/gift.dart';
import 'package:memory_gifts/features/gift/domain/repository/gift_repository.dart';
import 'package:memory_gifts/features/people/domain/entities/person.dart';
import 'package:memory_gifts/features/people/domain/repository/people_repository.dart';
import 'package:memory_gifts/features/person/presentation/cubit/person_state.dart';
import 'package:memory_gifts/features/person/presentation/model/gift_filter.dart';
import 'package:memory_gifts/features/person/presentation/model/person_sources.dart';

class PersonCubit extends SafeCubit<PersonState> with SkeletonLoading {
  @override
  bool isSkeleton(PersonState state) => state is PersonLoading;

  PersonCubit({
    required Person person,
    required String uid,
    required List<String> groupIds,
    required PeopleRepository peopleRepository,
    required GiftRepository giftRepository,
  }) : _person = person,
       _uid = uid,
       _groupIds = groupIds,
       _peopleRepository = peopleRepository,
       _giftRepository = giftRepository,
       super(const PersonLoading());

  final Person _person;
  final String _uid;
  final List<String> _groupIds;
  final PeopleRepository _peopleRepository;
  final GiftRepository _giftRepository;
  PersonSources _sources = const PersonSources();
  List<StreamSubscription<void>> _subscriptions = const [];

  void start() {
    holdSkeleton();
    _subscriptions = [
      _giftRepository
          .watchVisibleGifts(_uid)
          .listen(
            (r) => _update(r.map((g) => _sources.copyWith(gifts: Some(g)))),
          ),
      _giftRepository
          .watchVisibleReservations(_uid)
          .listen(
            (r) => _update(
              r.map((res) => _sources.copyWith(reservations: Some(res))),
            ),
          ),
    ];
    _peopleRepository
        .loadPeople(_groupIds)
        .map((people) => _sources.copyWith(people: Some(people)))
        .run()
        .then(_update);
  }

  Future<Unit> retry() async {
    await Future.wait(_subscriptions.map((s) => s.cancel()));
    _sources = const PersonSources();
    emit(const PersonLoading());
    start();
    return unit;
  }

  void selectFilter(GiftFilter filter) =>
      _whenLoaded((loaded) => emit(loaded.copyWith(filter: filter)));

  void selectOccasion(Option<GiftOccasion> occasion) =>
      _whenLoaded((loaded) => emit(loaded.copyWith(occasion: occasion)));

  void reserve(Gift gift) =>
      _act(gift.id, _giftRepository.reserve(gift: gift, uid: _uid));

  void cancel(Gift gift) =>
      _act(gift.id, _giftRepository.cancelReservation(gift.id));

  void _act(String giftId, TaskEither<Failure, Unit> action) =>
      _whenLoaded((loaded) {
        emit(loaded.copyWith(pendingIds: {...loaded.pendingIds, giftId}));
        action
            .match(
              (failure) => _settled(giftId, Some(failure)),
              (_) => _settled(giftId, const None()),
            )
            .map(emit)
            .run();
      });

  PersonState _settled(String giftId, Option<Failure> failure) =>
      switch (state) {
        final PersonLoaded loaded => loaded.copyWith(
          pendingIds: {...loaded.pendingIds}..remove(giftId),
          actionFailure: failure.match(() => loaded.actionFailure, Some.new),
        ),
        final other => other,
      };

  void _whenLoaded(void Function(PersonLoaded loaded) action) =>
      switch (state) {
        final PersonLoaded loaded => action(loaded),
        PersonLoading() || PersonFailed() => null,
      };

  void _update(Either<Failure, PersonSources> result) => emit(
    result.match(PersonFailed.new, (sources) {
      _sources = sources;
      return sources
          .overview(person: _person, uid: _uid, today: DateTime.now())
          .match<PersonState>(
            () => state,
            (overview) => switch (state) {
              final PersonLoaded loaded => loaded.copyWith(overview: overview),
              PersonLoading() ||
              PersonFailed() => PersonLoaded(overview: overview),
            },
          );
    }),
  );

  @override
  Future<void> close() async {
    await Future.wait(_subscriptions.map((s) => s.cancel()));
    return super.close();
  }
}
