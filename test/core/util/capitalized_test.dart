import 'package:flutter_test/flutter_test.dart';
import 'package:memory_gifts/core/util/capitalized.dart';

void main() {
  test('only the first letter is capitalized', () {
    expect(capitalized('hugues'), 'Hugues');
    expect(capitalized(' élodie '), 'Élodie');
    expect(capitalized('Jean de la Tour'), 'Jean de la Tour');
    expect(capitalized(''), '');
  });
}
