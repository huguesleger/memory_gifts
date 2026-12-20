import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/features/child/data/child_mapper.dart';
import 'package:memory_gifts/features/child/domain/entities/child_draft.dart';
import 'package:memory_gifts/features/profile/domain/entities/birthday.dart';
import 'package:memory_gifts/features/profile/domain/entities/useful_info.dart';

void main() {
  test('les infos utiles d\'un enfant sont écrites puis relues', () {
    const info = UsefulInfo(top: '4 ans', shoes: '27', allergies: ['Arachide']);
    final json = childDraftToJson(
      const ChildDraft(
        displayName: 'Sacha',
        birthday: Birthday(day: 7, month: 5, year: Some(2023)),
        photo: None(),
        keptPhotoUrl: None(),
        parentIds: ['hugues'],
        groupIds: ['g1'],
        usefulInfo: info,
      ),
    );
    expect(childFromJson('sacha', json).usefulInfo, info);
  });
}
