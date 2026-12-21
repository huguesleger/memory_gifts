import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/failures/failure.dart';
import 'package:memory_gifts/features/child/domain/entities/child_profile.dart';
import 'package:memory_gifts/features/child/domain/repository/child_repository.dart';
import 'package:memory_gifts/features/gift/domain/repository/gift_repository.dart';
import 'package:memory_gifts/features/group/domain/entities/family_group.dart';
import 'package:memory_gifts/features/group/domain/repository/group_repository.dart';
import 'package:memory_gifts/features/home/presentation/cubit/home_cubit.dart';
import 'package:memory_gifts/features/people/domain/repository/people_repository.dart';
import 'package:mocktail/mocktail.dart';

class _People extends Mock implements PeopleRepository {}

class _Gifts extends Mock implements GiftRepository {}

class _Groups extends Mock implements GroupRepository {}

class _Children extends Mock implements ChildRepository {}

void main() {
  late StreamController<Either<Failure, Option<FamilyGroup>>> group;
  late StreamController<Either<Failure, List<ChildProfile>>> children;
  late _People people;
  late HomeCubit cubit;

  setUp(() {
    group = StreamController();
    children = StreamController();
    people = _People();
    final gifts = _Gifts();
    final groups = _Groups();
    final childRepository = _Children();
    when(() => people.loadPeople(any())).thenReturn(TaskEither.of(const []));
    when(
      () => gifts.watchVisibleGifts(any()),
    ).thenAnswer((_) => const Stream.empty());
    when(
      () => gifts.watchVisibleReservations(any()),
    ).thenAnswer((_) => const Stream.empty());
    when(() => groups.watchGroup('g1')).thenAnswer((_) => group.stream);
    when(
      () => childRepository.watchChildrenOf('me'),
    ).thenAnswer((_) => children.stream);
    cubit = HomeCubit(
      uid: 'me',
      groupIds: const ['g1'],
      peopleRepository: people,
      giftRepository: gifts,
      groupRepository: groups,
      childRepository: childRepository,
    )..start();
  });

  tearDown(() => cubit.close());

  test('recharge les personnes quand le groupe change', () async {
    group
      ..add(const Right(None()))
      ..add(const Right(None()));
    await pumpEventQueue();
    verify(() => people.loadPeople(const ['g1'])).called(2);
  });

  test('recharge les personnes quand un enfant change', () async {
    children
      ..add(const Right([]))
      ..add(const Right([]));
    await pumpEventQueue();
    verify(() => people.loadPeople(const ['g1'])).called(2);
  });
}
