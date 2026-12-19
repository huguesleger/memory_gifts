import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/services/image/image_picker_service.dart';
import 'package:memory_gifts/core/util/safe_cubit.dart';
import 'package:memory_gifts/features/gift/domain/entities/gift.dart';
import 'package:memory_gifts/features/gift/domain/repository/gift_repository.dart';
import 'package:memory_gifts/features/gift_form/presentation/cubit/gift_form_state.dart';
import 'package:memory_gifts/features/gift_form/presentation/model/form_submission.dart';
import 'package:memory_gifts/features/gift_form/presentation/model/gift_form_choices.dart';
import 'package:memory_gifts/features/gift_form/presentation/model/visibility_mode.dart';
import 'package:memory_gifts/features/people/domain/repository/people_repository.dart';

class GiftFormCubit extends SafeCubit<GiftFormState> {
  GiftFormCubit({
    required String uid,
    required List<String> groupIds,
    required Option<String> recipientId,
    required PeopleRepository peopleRepository,
    required GiftRepository giftRepository,
    required ImagePickerService imagePicker,
  }) : _uid = uid,
       _groupIds = groupIds,
       _recipientId = recipientId,
       _peopleRepository = peopleRepository,
       _giftRepository = giftRepository,
       _imagePicker = imagePicker,
       super(const GiftFormLoading());

  final String _uid;
  final List<String> _groupIds;
  final Option<String> _recipientId;
  final PeopleRepository _peopleRepository;
  final GiftRepository _giftRepository;
  final ImagePickerService _imagePicker;

  void start() => _peopleRepository
      .loadCircle(_groupIds)
      .match<GiftFormState>(GiftFormFailed.new, (circle) {
        final blank = GiftFormReady(
          circle: circle,
          uid: _uid,
          recipientId: const None(),
          groupIds: const {},
        );
        return _recipientId.match(
          () => blank,
          (id) => _withRecipient(blank, id),
        );
      })
      .map(emit)
      .run();

  void retry() {
    emit(const GiftFormLoading());
    start();
  }

  void selectRecipient(String id) => _edit((form) => _withRecipient(form, id));

  void changeTitle(String value) =>
      _edit((form) => form.copyWith(title: value));

  void changeUrl(String value) => _edit((form) => form.copyWith(url: value));

  void changePrice(String value) =>
      _edit((form) => form.copyWith(price: value));

  void changeNote(String value) => _edit((form) => form.copyWith(note: value));

  void toggleOccasion(GiftOccasion occasion) => _edit(
    (form) => form.copyWith(
      occasion: form.isOccasion(occasion) ? const None() : Some(occasion),
    ),
  );

  void selectMode(VisibilityMode mode) =>
      _edit((form) => form.copyWith(mode: mode));

  void toggleGroup(String id) =>
      _edit((form) => form.copyWith(groupIds: _toggle(form.groupIds, id)));

  void toggleInvite(String id) =>
      _edit((form) => form.copyWith(invitedIds: _toggle(form.invitedIds, id)));

  void removePhoto() => _edit((form) => form.copyWith(photo: const None()));

  void pickPhoto(PhotoSource source) => _imagePicker
      .pick(source, maxWidth: ImagePickerService.giftWidth)
      .match(
        (failure) =>
            _current((form) => form.copyWith(submission: SaveFailed(failure))),
        (photo) => _current(
          (form) => photo.match(
            () => form,
            (bytes) => form.copyWith(photo: Some(bytes)),
          ),
        ),
      )
      .map((next) => next.map(emit))
      .run();

  void submit() => _ready(
    (form) => form.draft.match(() => emit(form.copyWith(showErrors: true)), (
      draft,
    ) {
      emit(form.copyWith(showErrors: true, submission: const Saving()));
      _giftRepository
          .createGift(draft)
          .match<FormSubmission>(SaveFailed.new, (_) => const Saved())
          .map(
            (submission) =>
                _current((form) => form.copyWith(submission: submission)),
          )
          .map((next) => next.map(emit))
          .run();
    }),
  );

  GiftFormReady _withRecipient(GiftFormReady form, String id) {
    final chosen = form.copyWith(recipientId: Some(id));
    return chosen.copyWith(
      groupIds: chosen.sharedGroups.map((group) => group.id).toSet(),
      invitedIds: {...form.invitedIds}..remove(id),
    );
  }

  void _edit(GiftFormReady Function(GiftFormReady form) change) => _ready(
    (form) => emit(change(form).copyWith(submission: const Editing())),
  );

  void _ready(void Function(GiftFormReady form) action) => switch (state) {
    final GiftFormReady form => action(form),
    GiftFormLoading() || GiftFormFailed() => null,
  };

  Option<GiftFormReady> _current(
    GiftFormReady Function(GiftFormReady form) change,
  ) => switch (state) {
    final GiftFormReady form => Some(change(form)),
    GiftFormLoading() || GiftFormFailed() => const None(),
  };
}

Set<String> _toggle(Set<String> ids, String id) =>
    ids.contains(id) ? ({...ids}..remove(id)) : {...ids, id};
