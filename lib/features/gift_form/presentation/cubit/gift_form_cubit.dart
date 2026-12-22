import 'package:fpdart/fpdart.dart';
import 'package:intl/intl.dart';
import 'package:memory_gifts/features/link_preview/domain/entities/shared_link.dart';
import 'package:memory_gifts/core/services/image/image_picker_service.dart';
import 'package:memory_gifts/core/util/safe_cubit.dart';
import 'package:memory_gifts/features/gift/domain/entities/gift.dart';
import 'package:memory_gifts/features/gift/domain/repository/gift_repository.dart';
import 'package:memory_gifts/features/gift_form/presentation/cubit/gift_form_state.dart';
import 'package:memory_gifts/features/gift_form/presentation/model/form_submission.dart';
import 'package:memory_gifts/features/gift_form/presentation/model/gift_form_choices.dart';
import 'package:memory_gifts/features/gift_form/presentation/model/link_preview_status.dart';
import 'package:memory_gifts/features/gift_form/presentation/model/visibility_mode.dart';
import 'package:memory_gifts/features/link_preview/domain/entities/link_preview.dart';
import 'package:memory_gifts/features/link_preview/domain/repository/link_preview_repository.dart';
import 'package:memory_gifts/features/people/domain/repository/people_repository.dart';

class GiftFormCubit extends SafeCubit<GiftFormState> {
  GiftFormCubit({
    required String uid,
    required List<String> groupIds,
    required Option<String> recipientId,
    required Option<Gift> editing,
    required Option<SharedLink> sharedLink,
    required PeopleRepository peopleRepository,
    required LinkPreviewRepository linkPreviewRepository,
    required GiftRepository giftRepository,
    required ImagePickerService imagePicker,
  }) : _uid = uid,
       _groupIds = groupIds,
       _recipientId = recipientId,
       _editing = editing,
       _sharedLink = sharedLink,
       _peopleRepository = peopleRepository,
       _linkPreviewRepository = linkPreviewRepository,
       _giftRepository = giftRepository,
       _imagePicker = imagePicker,
       super(const GiftFormLoading());

  final String _uid;
  final List<String> _groupIds;
  final Option<String> _recipientId;
  final Option<Gift> _editing;
  final Option<SharedLink> _sharedLink;
  final PeopleRepository _peopleRepository;
  final LinkPreviewRepository _linkPreviewRepository;
  final GiftRepository _giftRepository;
  final ImagePickerService _imagePicker;

  Future<Unit> start() => _peopleRepository
      .loadCircle(_groupIds)
      .match<GiftFormState>(GiftFormFailed.new, (circle) {
        final blank = _sharedLink.match(
          () => GiftFormReady(
            circle: circle,
            uid: _uid,
            recipientId: const None(),
            groupIds: const {},
          ),
          (link) => GiftFormReady(
            circle: circle,
            uid: _uid,
            recipientId: const None(),
            groupIds: const {},
            url: link.url,
            title: link.title.getOrElse(() => ''),
            isFromLink: true,
            preview: const PreviewLoading(),
          ),
        );
        return _editing.match(
          () => _recipientId.match(
            () => blank,
            (id) => _withRecipient(blank, id),
          ),
          (gift) => _fromGift(blank, gift),
        );
      })
      .map(emit)
      .run()
      .then(
        (_) => _sharedLink.match(
          () => Future.value(unit),
          (link) => _loadPreview(link.url),
        ),
      );

  void retry() {
    emit(const GiftFormLoading());
    start();
  }

  void selectRecipient(String id) =>
      _edit((form) => form.isEditing ? form : _withRecipient(form, id));

  void changeTitle(String value) =>
      _edit((form) => form.copyWith(title: value));

  void changeUrl(String value) => _edit((form) => form.copyWith(url: value));

  Future<Unit> applyLink(String url) {
    _edit(
      (form) => form.copyWith(
        url: url,
        isFromLink: true,
        preview: const PreviewLoading(),
      ),
    );
    return _loadPreview(url);
  }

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

  void removePhoto() => _edit(
    (form) => form.copyWith(
      photo: const None(),
      existingImageUrl: const None(),
      isSitePhoto: false,
    ),
  );

  void pickPhoto(PhotoSource source) => _imagePicker
      .pick(source, maxWidth: ImagePickerService.giftWidth)
      .match(
        (failure) =>
            _current((form) => form.copyWith(submission: SaveFailed(failure))),
        (photo) => _current(
          (form) => photo.match(
            () => form,
            (bytes) => form.copyWith(photo: Some(bytes), isSitePhoto: false),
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
      form.editingId
          .match(
            () => _giftRepository.createGift(draft),
            (giftId) => _giftRepository.updateGift(
              giftId: giftId,
              draft: draft,
              keptImageUrl: form.existingImageUrl,
            ),
          )
          .match<FormSubmission>(SaveFailed.new, (_) => const Saved())
          .map(
            (submission) =>
                _current((form) => form.copyWith(submission: submission)),
          )
          .map((next) => next.map(emit))
          .run();
    }),
  );

  Future<Unit> _loadPreview(String url) => _linkPreviewRepository
      .preview(url)
      .match(
        (_) => _current(
          (form) => form.copyWith(
            preview: _status(
              form,
              titleFilled: false,
              priceFilled: false,
              photoFilled: false,
            ),
          ),
        ),
        (preview) => _current((form) => _withPreview(form, preview)),
      )
      .map((next) => next.map(emit))
      .map((_) => unit)
      .run();

  GiftFormReady _withPreview(GiftFormReady form, LinkPreview preview) {
    final title = preview.title.filter(
      (_) => form.title.trim().isEmpty || _isSharedTitle(form),
    );
    final price = preview.price.filter((_) => form.price.trim().isEmpty);
    final image = preview.image.filter((_) => form.photo.isNone());
    return form.copyWith(
      title: title.getOrElse(() => form.title),
      price: price.map(_priceFormat.format).getOrElse(() => form.price),
      photo: image.alt(() => form.photo),
      isSitePhoto: image.isSome() || form.isSitePhoto,
      preview: _status(
        form,
        titleFilled: title.isSome(),
        priceFilled: price.isSome(),
        photoFilled: image.isSome(),
      ),
    );
  }

  LinkPreviewStatus _status(
    GiftFormReady form, {
    required bool titleFilled,
    required bool priceFilled,
    required bool photoFilled,
  }) => titleFilled || _isSharedTitle(form)
      ? PreviewDone(
          titleFilled: true,
          priceFilled: priceFilled,
          photoFilled: photoFilled,
        )
      : form.title.trim().isNotEmpty
      ? PreviewDone(
          titleFilled: false,
          priceFilled: priceFilled,
          photoFilled: photoFilled,
        )
      : PreviewFailed(priceFilled: priceFilled, photoFilled: photoFilled);

  bool _isSharedTitle(GiftFormReady form) => _sharedLink
      .flatMap((link) => link.title)
      .match(() => false, (title) => title == form.title);

  GiftFormReady _fromGift(GiftFormReady blank, Gift gift) => GiftFormReady(
    circle: blank.circle,
    uid: blank.uid,
    recipientId: Some(gift.recipientId),
    editingId: Some(gift.id),
    existingImageUrl: gift.imageUrl,
    title: gift.title,
    url: gift.url.getOrElse(() => ''),
    price: gift.price.map(_priceFormat.format).getOrElse(() => ''),
    note: gift.note.getOrElse(() => ''),
    occasion: gift.occasion,
    mode: switch (gift.visibility) {
      GroupsVisibility() => const GroupsMode(),
      PrivateVisibility() => const PrivateMode(),
    },
    groupIds: switch (gift.visibility) {
      GroupsVisibility(:final groupIds) => groupIds.toSet(),
      PrivateVisibility() => const {},
    },
    invitedIds: switch (gift.visibility) {
      GroupsVisibility() => const {},
      PrivateVisibility(:final invitedIds) => invitedIds.toSet(),
    },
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

final NumberFormat _priceFormat = NumberFormat('0.##', 'fr_FR');

Set<String> _toggle(Set<String> ids, String id) =>
    ids.contains(id) ? ({...ids}..remove(id)) : {...ids, id};
