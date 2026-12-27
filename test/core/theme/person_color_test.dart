import 'package:flutter_test/flutter_test.dart';
import 'package:memory_gifts/core/widgets/avatar/person_avatar.dart';

void main() {
  test('a person keeps the same color for the same id', () {
    expect(PersonAvatar.colorsOf('sacha'), PersonAvatar.colorsOf('sacha'));
  });

  test('ids spread over the whole palette', () {
    final colors = {
      for (var i = 0; i < 40; i++) PersonAvatar.colorsOf('person$i'),
    };
    expect(colors.length, PersonAvatar.palette.length);
  });
}
