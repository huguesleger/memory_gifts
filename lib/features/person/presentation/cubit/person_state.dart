import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/failures/failure.dart';
import 'package:memory_gifts/features/gift/domain/entities/gift.dart';
import 'package:memory_gifts/features/person/presentation/model/gift_filter.dart';
import 'package:memory_gifts/features/person/presentation/model/person_gift.dart';
import 'package:memory_gifts/features/person/presentation/model/person_overview.dart';

sealed class PersonState {
  const PersonState();
}

final class PersonLoading extends PersonState {
  const PersonLoading();
}

final class PersonLoaded extends PersonState {
  const PersonLoaded({
    required this.overview,
    this.filter = const AvailableFilter(),
    this.occasion = const None(),
    this.pendingIds = const {},
    this.actionFailure = const None(),
  });

  final PersonOverview overview;
  final GiftFilter filter;
  final Option<GiftOccasion> occasion;
  final Set<String> pendingIds;
  final Option<Failure> actionFailure;

  List<PersonGift> get visibleGifts => overview.gifts
      .where((gift) => overview.isMe || filter.accepts(gift.status))
      .where(
        (gift) => occasion.match(
          () => true,
          (selected) => gift.gift.occasion.match(
            () => false,
            (o) => o.runtimeType == selected.runtimeType,
          ),
        ),
      )
      .toList();

  int countFor(GiftFilter filter) =>
      overview.gifts.where((gift) => filter.accepts(gift.status)).length;

  PersonLoaded copyWith({
    PersonOverview? overview,
    GiftFilter? filter,
    Option<GiftOccasion>? occasion,
    Set<String>? pendingIds,
    Option<Failure>? actionFailure,
  }) => PersonLoaded(
    overview: overview ?? this.overview,
    filter: filter ?? this.filter,
    occasion: occasion ?? this.occasion,
    pendingIds: pendingIds ?? this.pendingIds,
    actionFailure: actionFailure ?? this.actionFailure,
  );
}

final class PersonFailed extends PersonState {
  const PersonFailed(this.failure);

  final Failure failure;
}
