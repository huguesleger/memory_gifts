import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/failures/failure.dart';
import 'package:memory_gifts/core/services/image/image_picker_service.dart';
import 'package:memory_gifts/features/gift/domain/repository/gift_repository.dart';
import 'package:memory_gifts/features/gift_form/presentation/cubit/gift_form_cubit.dart';
import 'package:memory_gifts/features/gift_form/presentation/cubit/gift_form_state.dart';
import 'package:memory_gifts/features/gift_form/presentation/model/link_preview_status.dart';
import 'package:memory_gifts/features/link_preview/domain/entities/link_preview.dart';
import 'package:memory_gifts/features/link_preview/domain/entities/shared_link.dart';
import 'package:memory_gifts/features/link_preview/domain/repository/link_preview_repository.dart';
import 'package:memory_gifts/features/people/domain/entities/circle.dart';
import 'package:memory_gifts/features/people/domain/repository/people_repository.dart';
import 'package:mocktail/mocktail.dart';

class _People extends Mock implements PeopleRepository {}

class _Gifts extends Mock implements GiftRepository {}

class _Picker extends Mock implements ImagePickerService {}

class _Preview extends Mock implements LinkPreviewRepository {}

const _link = 'https://amzn.eu/d/3xYzQ7a';

GiftFormCubit _cubit(
  _Preview preview, {
  Option<String> sharedTitle = const None(),
}) {
  final people = _People();
  when(
    () => people.loadCircle(any()),
  ).thenReturn(TaskEither.of(const Circle(groups: [], people: [])));
  return GiftFormCubit(
    uid: 'me',
    groupIds: const ['g1'],
    recipientId: const None(),
    editing: const None(),
    sharedLink: Some(SharedLink(url: _link, title: sharedTitle)),
    peopleRepository: people,
    linkPreviewRepository: preview,
    giftRepository: _Gifts(),
    imagePicker: _Picker(),
  );
}

GiftFormReady _ready(GiftFormCubit cubit) => cubit.state as GiftFormReady;

void main() {
  test('remplit titre, prix et image depuis l’aperçu', () async {
    final preview = _Preview();
    final image = Uint8List.fromList([1, 2, 3]);
    when(() => preview.preview(_link)).thenReturn(
      TaskEither.of(
        LinkPreview(
          url: _link,
          title: const Some('Liseuse 6 pouces'),
          price: const Some(149.99),
          image: Some(image),
        ),
      ),
    );
    final cubit = _cubit(preview);
    await cubit.start();
    final form = _ready(cubit);
    expect(form.url, _link);
    expect(form.isFromLink, isTrue);
    expect(form.title, 'Liseuse 6 pouces');
    expect(form.price, '149,99');
    expect(form.photo, Some(image));
    expect(form.preview.titleFilled, isTrue);
    expect(form.preview.priceFilled, isTrue);
  });

  test('garde le lien et signale l’échec si la page est illisible', () async {
    final preview = _Preview();
    when(
      () => preview.preview(_link),
    ).thenReturn(TaskEither.left(const NetworkFailure('timeout')));
    final cubit = _cubit(preview);
    await cubit.start();
    final form = _ready(cubit);
    expect(form.url, _link);
    expect(form.title, '');
    expect(form.preview, isA<PreviewFailed>());
  });

  test('un aperçu sans titre compte comme un échec', () async {
    final preview = _Preview();
    when(() => preview.preview(_link)).thenReturn(
      TaskEither.of(
        const LinkPreview(
          url: _link,
          title: None(),
          price: Some(20),
          image: None(),
        ),
      ),
    );
    final cubit = _cubit(preview);
    await cubit.start();
    expect(_ready(cubit).preview, isA<PreviewFailed>());
    expect(_ready(cubit).price, '20');
  });

  test('garde le titre du partage quand la page est bloquée', () async {
    final preview = _Preview();
    when(
      () => preview.preview(_link),
    ).thenReturn(TaskEither.left(const NetworkFailure('403')));
    final cubit = _cubit(preview, sharedTitle: const Some('MacBook Air 13'));
    await cubit.start();
    final form = _ready(cubit);
    expect(form.title, 'MacBook Air 13');
    expect(form.preview.titleFilled, isTrue);
  });

  test('préfère le titre de la page au titre du partage', () async {
    final preview = _Preview();
    when(() => preview.preview(_link)).thenReturn(
      TaskEither.of(
        const LinkPreview(
          url: _link,
          title: Some('Liseuse 6 pouces'),
          price: None(),
          image: None(),
        ),
      ),
    );
    final cubit = _cubit(preview, sharedTitle: const Some('Liseuse - Amazon'));
    await cubit.start();
    expect(_ready(cubit).title, 'Liseuse 6 pouces');
  });
}
